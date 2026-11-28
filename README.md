
![Row-Major Matrix Layout](svg_diagrams/fig2_memory_layout.svg)


# GEMM Cache Hierarchy & Pipeline Benchmark (`gemm_cache_bench`)

Supporting code, raw benchmark datasets, Intel VTune Profiler reports, and reproduction instructions for the research paper:

> **Microarchitectural Cache Hierarchy Bottlenecks and Instruction-Level Stalls in Tiled Matrix Multiplication: An Empirical Investigation on x86-64 Hardware**  
> Architecture of Computers (CII3SE003CI) · Student Research Challenge  
> Author(s): Andrii Hol, 80715

---

## 1. Repository Contents

- `Cargo.toml` / `Cargo.lock` — Rust package manifest and locked dependency graph.
- `src/main.rs` — Primary statistical benchmark (`gemm_cache_bench`), comparing naive `i-j-k` and cache-blocked (`ii-jj-kk` / `i-k-j`) `f32` matrix multiplication across `N ∈ {64, 128, 256, 512, 1024, 2048}` and `B ∈ {8, 16, 32, 64, 128}`.
- `src/bin/vtune_probe.rs` — Isolated single-size (`N = 1024`) profiling target (`vtune_probe`) used for Intel VTune hotspot sampling and x86-64 disassembly extraction. 
- `benchmark_results.csv` — Raw empirical measurements (`36` configurations, `n = 50` timed iterations after `3` warmup runs, 95% Student-t confidence intervals, and `GFLOP/s`).
- `vtune/` — Exported Intel VTune Profiler `r001hs` summary (`r001hs_summary.txt`) and x86-64 disassembly excerpts (`r001hs_disassembly.txt`).

---

## 2. Reference Hardware & Software Environment

All baseline measurements reported in the paper were collected on:
- **CPU:** Intel(R) Core(TM) i5-10300H @ 2.50 GHz (Comet Lake, 4 cores / 8 logical processors; single-threaded execution)
- **Cache Hierarchy:** L1d `32 KiB` per core (8-way, 64 B line; `256 KiB` total L1 across 4 cores), L2 `256 KiB` per core (4-way; `1 MiB` total), L3 `8 MiB` shared (16-way)
- **Memory:** `16 GiB` (`2 × 8 GiB`) DDR4-2933, dual-channel
- **OS:** Microsoft Windows 10 x86-64
- **Toolchain:** Rust `rustc 1.97.1 (8bab26f4f 2026-07-14)` (`release` profile with `debuginfo` enabled)
- **Profiler:** Intel VTune Profiler (`User-mode sampling and tracing`, Hotspots analysis)

---

## 3. Reproduction Instructions

### Prerequisites
1. Install the Rust toolchain via [rustup](https://rustup.rs/). Verify installation:
   ```bash
   rustc --version
   cargo --version
   ```

2.  (Optional, for assembly profiling) Install Intel VTune Profiler (part of
    Intel oneAPI Base Toolkit).

Step 1: Clone and Build Release Binaries

git clone https://github.com/13-4dev/gemm-cache-bench-rust.git
cd gemm-cache-bench-rust
cargo build --release

Step 2: Run the Statistical Benchmark

Execute the primary benchmark:

cargo run --release --bin gemm_cache_bench

(Note: Full execution takes ~80–120 minutes depending on CPU due to 50
iterations of the unoptimized naive i-j-k kernel at N = 2048, which averages
~98.3 s per iteration.)

Step 3: Reproduce Intel VTune Hotspots & Disassembly (Optional)

 open vtune_r001hs in the Intel VTune GUI
gemm_naive_probe, gemm_tiled_b64_probe, and gemm_tiled_b128_probe to inspect the
x86-64 / AVX2 assembly blocks (Blocks 4–12 and Block 9).

4. Mapping Outputs to the Paper

| Paper Element                           | Source File in Repository      |
| :-------------------------------------- | :----------------------------- |
| Table 2, Figure 1, Figure 2, Appendix A | `benchmark_results.csv`        |
| Table 3, Figure 3 (profiling stats)     | `vtune/r001hs_summary.txt`     |
| Section 3.3, Section 4.2, Appendix B    | `vtune/r001hs_disassembly.txt` |

5. Reproducibility Notes

  - Numerical correctness (max_abs_diff = 0.00e0) and compiler code-generation
    patterns (scalar xmm0 + inner-loop bounds checks in naive vs. AVX2 ymm +
    hoisted bounds checks + vmovups L1 traffic in tiled) are deterministic for
    the specified rustc release configuration on x86-64 AVX2 targets.
  - Absolute latencies and GFLOP/s vary across CPU models, cache geometries, RAM
    frequencies, and OS background activity; however, the DRAM spill collapse at
    N >= 1024 and cache-conflict sensitivity at power-of-two strides remain
    structurally reproducible.
