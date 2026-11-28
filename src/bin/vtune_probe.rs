use std::alloc::{alloc_zeroed, dealloc, handle_alloc_error, Layout};
use std::hint::black_box;
use std::ptr::NonNull;

const CACHE_LINE_BYTES: usize = 64;

struct AlignedF32Buffer {
    ptr: NonNull<f32>,
    len: usize,
    layout: Layout,
}

impl AlignedF32Buffer {
    fn new_zeroed(len: usize) -> Self {
        let byte_size = len.checked_mul(std::mem::size_of::<f32>()).unwrap();
        let layout = Layout::from_size_align(byte_size, CACHE_LINE_BYTES).unwrap();
        let raw_ptr = unsafe { alloc_zeroed(layout) } as *mut f32;
        let ptr = NonNull::new(raw_ptr).unwrap_or_else(|| handle_alloc_error(layout));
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

impl Drop for AlignedF32Buffer {
    fn drop(&mut self) {
        unsafe { dealloc(self.ptr.as_ptr() as *mut u8, self.layout) };
    }
}

fn init_matrix(buf: &mut [f32], n: usize, seed: u64) {
    let mut state = seed.wrapping_add(0x9E37_79B9_7F4A_7C15);
    for i in 0..n {
        for val in &mut buf[i * n..(i + 1) * n] {
            state = state.wrapping_add(0x9E37_79B9_7F4A_7C15);
            let mut z = state;
            z = (z ^ (z >> 30)).wrapping_mul(0xBF58_476D_1CE4_E5B9);
            z = (z ^ (z >> 27)).wrapping_mul(0x94D0_49BB_1331_11EB);
            z ^= z >> 31;
            *val = ((z >> 40) as f32) * (1.0 / 16_777_216.0) - 0.5;
        }
    }
}

#[inline(never)]
pub fn gemm_naive_probe(n: usize, a: &[f32], b: &[f32], c: &mut [f32]) {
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
pub fn gemm_tiled_b64_probe(n: usize, a: &[f32], b: &[f32], c: &mut [f32]) {
    let block_size = 64;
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

#[inline(never)]
pub fn gemm_tiled_b128_probe(n: usize, a: &[f32], b: &[f32], c: &mut [f32]) {
    let block_size = 128;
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

fn main() {
    let n = 1024;
    let len = n * n;

    let mut a = AlignedF32Buffer::new_zeroed(len);
    let mut b = AlignedF32Buffer::new_zeroed(len);
    let mut c = AlignedF32Buffer::new_zeroed(len);

    init_matrix(a.as_mut_slice(), n, 1124);
    init_matrix(b.as_mut_slice(), n, 1224);

    println!("Running VTune probe at N={n}...");

    for _ in 0..3 {
        c.fill_zero();
        gemm_naive_probe(n, black_box(a.as_slice()), black_box(b.as_slice()), black_box(c.as_mut_slice()));
        black_box(c.as_slice());
    }
    println!("  gemm_naive_probe done.");

    for _ in 0..35 {
        c.fill_zero();
        gemm_tiled_b64_probe(n, black_box(a.as_slice()), black_box(b.as_slice()), black_box(c.as_mut_slice()));
        black_box(c.as_slice());
    }
    println!("  gemm_tiled_b64_probe done.");

    for _ in 0..25 {
        c.fill_zero();
        gemm_tiled_b128_probe(n, black_box(a.as_slice()), black_box(b.as_slice()), black_box(c.as_mut_slice()));
        black_box(c.as_slice());
    }
    println!("  gemm_tiled_b128_probe done.");
}