use std::alloc::{alloc_zeroed, dealloc, handle_alloc_error, Layout};
use std::fs::File;
use std::hint::black_box;
use std::io::{self, BufWriter, Write};
use std::ops::{Deref, DerefMut};
use std::ptr::NonNull;
use std::time::Instant;

const CACHE_LINE_BYTES: usize = 64;
const MATRIX_SIZES: [usize; 6] = [64, 128, 256, 512, 1024, 2048];
const TILE_SIZES: [usize; 5] = [8, 16, 32, 64, 128];
const WARMUP_ITERS: usize = 3;
const MEASURED_ITERS: usize = 50;

const T_CRIT_95_DF49: f64 = 2.00957523712924;

struct AlignedF32Buffer {
    ptr: NonNull<f32>,
    len: usize,
    layout: Layout,
}

impl AlignedF32Buffer {
    fn new_zeroed(len: usize) -> Self {
        assert!(len > 0, "Buffer length must be greater than zero");
        let byte_size = len
            .checked_mul(std::mem::size_of::<f32>())
            .expect("Buffer byte size overflow");
        let layout = Layout::from_size_align(byte_size, CACHE_LINE_BYTES)
            .expect("Invalid 64-byte aligned layout");

        let raw_ptr = unsafe { alloc_zeroed(layout) } as *mut f32;
        let ptr = match NonNull::new(raw_ptr) {
            Some(p) => p,
            None => handle_alloc_error(layout),
        };

        assert_eq!(
            (ptr.as_ptr() as usize) % CACHE_LINE_BYTES,
            0,
            "Allocated buffer is not 64-byte aligned"
        );

        Self { ptr, len, layout }
    }

    fn fill_zero(&mut self) {
        self.as_mut_slice().fill(0.0);
    }

    fn as_slice(&self) -> &[f32] {
        unsafe { std::slice::from_raw_parts(self.ptr.as_ptr(), self.len) }
    }

    fn as_mut_slice(&mut self) -> &mut [f32] {
        unsafe { std::slice::from_raw_parts_mut(self.ptr.as_ptr(), self.len) }
    }
}

impl Deref for AlignedF32Buffer {
    type Target = [f32];

    fn deref(&self) -> &Self::Target {
        self.as_slice()
    }
}

impl DerefMut for AlignedF32Buffer {
    fn deref_mut(&mut self) -> &mut Self::Target {
        self.as_mut_slice()
    }
}

impl Drop for AlignedF32Buffer {
    fn drop(&mut self) {
        // SAFETY: `ptr` was allocated using `alloc_zeroed` with `self.layout`.
        unsafe { dealloc(self.ptr.as_ptr() as *mut u8, self.layout) };
    }
}

struct Stats {
    mean_ms: f64,
    stddev_ms: f64,
    ci95_margin_ms: f64,
    ci95_lower_ms: f64,
    ci95_upper_ms: f64,
    min_ms: f64,
    max_ms: f64,
    gflops: f64,
}

fn compute_stats(samples_ms: &[f64], matrix_size: usize) -> Stats {
    let count = samples_ms.len();
    assert_eq!(count, MEASURED_ITERS, "Unexpected sample count");

    let n_f64 = count as f64;
    let mean_ms = samples_ms.iter().sum::<f64>() / n_f64;

    let variance = samples_ms
        .iter()
        .map(|&x| {
            let diff = x - mean_ms;
            diff * diff
        })
        .sum::<f64>()
        / (n_f64 - 1.0);

    let stddev_ms = variance.sqrt();
    let std_error = stddev_ms / n_f64.sqrt();
    let ci95_margin_ms = T_CRIT_95_DF49 * std_error;
    let ci95_lower_ms = mean_ms - ci95_margin_ms;
    let ci95_upper_ms = mean_ms + ci95_margin_ms;

    let min_ms = samples_ms.iter().copied().fold(f64::INFINITY, f64::min);
    let max_ms = samples_ms.iter().copied().fold(f64::NEG_INFINITY, f64::max);

    let total_flops = 2.0 * (matrix_size as f64).powi(3);
    let mean_sec = mean_ms / 1_000.0;
    let gflops = total_flops / (mean_sec * 1e9);

    Stats {
        mean_ms,
        stddev_ms,
        ci95_margin_ms,
        ci95_lower_ms,
        ci95_upper_ms,
        min_ms,
        max_ms,
        gflops,
    }
}

fn init_matrix(buf: &mut [f32], n: usize, seed: u64) {
    let mut state = seed.wrapping_add(0x9E37_79B9_7F4A_7C15);
    for i in 0..n {
        let row = &mut buf[i * n..(i + 1) * n];
        for val in row.iter_mut() {
            // SplitMix64 step
            state = state.wrapping_add(0x9E37_79B9_7F4A_7C15);
            let mut z = state;
            z = (z ^ (z >> 30)).wrapping_mul(0xBF58_476D_1CE4_E5B9);
            z = (z ^ (z >> 27)).wrapping_mul(0x94D0_49BB_1331_11EB);
            z ^= z >> 31;
            let normalized = ((z >> 40) as f32) * (1.0 / 16_777_216.0) - 0.5;
            *val = normalized;
        }
    }
}

#[inline(never)]
pub fn gemm_naive(n: usize, a: &[f32], b: &[f32], c: &mut [f32]) {
    for i in 0..n {
        for j in 0..n {
            let mut sum = 0.0f32;
            for k in 0..n {
                sum += a[i * n + k] * b[k * n + j];
            }
            c[i * n + j] = sum;
        }
    }
    black_box(c);
}


#[inline(never)]
pub fn gemm_tiled(n: usize, block_size: usize, a: &[f32], b: &[f32], c: &mut [f32]) {
    for ii in (0..n).step_by(block_size) {
        let i_end = (ii + block_size).min(n);
        for jj in (0..n).step_by(block_size) {
            let j_end = (jj + block_size).min(n);
            for kk in (0..n).step_by(block_size) {
                let k_end = (kk + block_size).min(n);
                for i in ii..i_end {
                    let c_row = &mut c[i * n + jj..i * n + j_end];
                    let a_row = &a[i * n + kk..i * n + k_end];
                    for (k_offset, &a_ik) in a_row.iter().enumerate() {
                        let k = kk + k_offset;
                        let b_row = &b[k * n + jj..k * n + j_end];
                        for (c_val, &b_val) in c_row.iter_mut().zip(b_row.iter()) {
                            *c_val += a_ik * b_val;
                        }
                    }
                }
            }
        }
    }
    black_box(c);
}

fn verify_correctness() {
    let n = 64;
    let b_size = 16;
    let len = n * n;

    let mut a = AlignedF32Buffer::new_zeroed(len);
    let mut b = AlignedF32Buffer::new_zeroed(len);
    let mut c_naive = AlignedF32Buffer::new_zeroed(len);
    let mut c_tiled = AlignedF32Buffer::new_zeroed(len);

    init_matrix(&mut a, n, 1);
    init_matrix(&mut b, n, 2);

    gemm_naive(n, &a, &b, &mut c_naive);
    gemm_tiled(n, b_size, &a, &b, &mut c_tiled);

    let max_diff = c_naive
        .iter()
        .zip(c_tiled.iter())
        .map(|(&x, &y)| (x - y).abs())
        .fold(0.0f32, f32::max);

    assert!(
        max_diff < 1e-4,
        "Correctness check failed: max_diff = {max_diff}"
    );
    println!("Sanity check passed (N={n}, B={b_size}, max_abs_diff={max_diff:.2e}).");
}

fn benchmark_naive(
    n: usize,
    a: &AlignedF32Buffer,
    b: &AlignedF32Buffer,
    c: &mut AlignedF32Buffer,
) -> Stats {
    for _ in 0..WARMUP_ITERS {
        c.fill_zero();
        gemm_naive(
            n,
            black_box(a.as_slice()),
            black_box(b.as_slice()),
            black_box(c.as_mut_slice()),
        );
        black_box(c.as_slice());
    }

    let mut samples_ms = Vec::with_capacity(MEASURED_ITERS);
    for _ in 0..MEASURED_ITERS {
        c.fill_zero();
        let start = Instant::now();
        gemm_naive(
            n,
            black_box(a.as_slice()),
            black_box(b.as_slice()),
            black_box(c.as_mut_slice()),
        );
        let elapsed_ms = start.elapsed().as_secs_f64() * 1_000.0;
        black_box(c.as_slice());
        samples_ms.push(elapsed_ms);
    }

    compute_stats(&samples_ms, n)
}

fn benchmark_tiled(
    n: usize,
    block_size: usize,
    a: &AlignedF32Buffer,
    b: &AlignedF32Buffer,
    c: &mut AlignedF32Buffer,
) -> Stats {
    for _ in 0..WARMUP_ITERS {
        c.fill_zero();
        gemm_tiled(
            n,
            block_size,
            black_box(a.as_slice()),
            black_box(b.as_slice()),
            black_box(c.as_mut_slice()),
        );
        black_box(c.as_slice());
    }

    let mut samples_ms = Vec::with_capacity(MEASURED_ITERS);
    for _ in 0..MEASURED_ITERS {
        c.fill_zero();
        let start = Instant::now();
        gemm_tiled(
            n,
            block_size,
            black_box(a.as_slice()),
            black_box(b.as_slice()),
            black_box(c.as_mut_slice()),
        );
        let elapsed_ms = start.elapsed().as_secs_f64() * 1_000.0;
        black_box(c.as_slice());
        samples_ms.push(elapsed_ms);
    }

    compute_stats(&samples_ms, n)
}

fn write_csv_row(
    writer: &mut BufWriter<File>,
    algorithm: &str,
    n: usize,
    block_size: &str,
    stats: &Stats,
) -> io::Result<()> {
    writeln!(
        writer,
        "{algorithm},{n},{block_size},{MEASURED_ITERS},{:.6},{:.6},{:.6},{:.6},{:.6},{:.6},{:.6},{:.4}",
        stats.mean_ms,
        stats.stddev_ms,
        stats.ci95_margin_ms,
        stats.ci95_lower_ms,
        stats.ci95_upper_ms,
        stats.min_ms,
        stats.max_ms,
        stats.gflops
    )?;
    writer.flush()
}

fn main() -> io::Result<()> {
    println!("=== GEMM Cache & Pipeline Benchmark (Windows x86-64) ===");
    println!(
        "Config: alignment={CACHE_LINE_BYTES}B, warmup={WARMUP_ITERS}, iterations={MEASURED_ITERS}, t_crit(df=49, 95%)={T_CRIT_95_DF49:.6}"
    );
    verify_correctness();

    let csv_path = "benchmark_results.csv";
    let file = File::create(csv_path)?;
    let mut writer = BufWriter::new(file);

    writeln!(
        writer,
        "algorithm,matrix_size,block_size,iterations,mean_ms,stddev_ms,ci95_margin_ms,ci95_lower_ms,ci95_upper_ms,min_ms,max_ms,gflops"
    )?;
    writer.flush()?;

    for &n in &MATRIX_SIZES {
        let len = n * n;
        let mem_mb = (len * std::mem::size_of::<f32>() * 3) as f64 / (1024.0 * 1024.0);
        println!("\n--- Matrix N = {n}x{n} (3 matrices total: {mem_mb:.2} MiB) ---");
        io::stdout().flush()?;

        let mut a = AlignedF32Buffer::new_zeroed(len);
        let mut b = AlignedF32Buffer::new_zeroed(len);
        let mut c = AlignedF32Buffer::new_zeroed(len);

        init_matrix(&mut a, n, 100 + n as u64);
        init_matrix(&mut b, n, 200 + n as u64);

        // Naive GEMM
        print!("  [Naive  i-j-k       ] running... ");
        io::stdout().flush()?;
        let naive_stats = benchmark_naive(n, &a, &b, &mut c);
        println!(
            "mean = {:>10.4} ms | std = {:>8.4} ms | 95% CI = +/- {:>8.4} ms | {:>7.3} GFLOP/s",
            naive_stats.mean_ms,
            naive_stats.stddev_ms,
            naive_stats.ci95_margin_ms,
            naive_stats.gflops
        );
        write_csv_row(&mut writer, "naive", n, "NA", &naive_stats)?;

        // GEMM sweep
        for &block_size in &TILE_SIZES {
            print!("  [Tiled  B={block_size:<3}        ] running... ");
            io::stdout().flush()?;
            let tiled_stats = benchmark_tiled(n, block_size, &a, &b, &mut c);
            println!(
                "mean = {:>10.4} ms | std = {:>8.4} ms | 95% CI = +/- {:>8.4} ms | {:>7.3} GFLOP/s",
                tiled_stats.mean_ms,
                tiled_stats.stddev_ms,
                tiled_stats.ci95_margin_ms,
                tiled_stats.gflops
            );
            let b_str = block_size.to_string();
            write_csv_row(&mut writer, "tiled", n, &b_str, &tiled_stats)?;
        }
    }

    println!("\nBenchmark complete. Results saved to '{csv_path}'.");
    Ok(())
}