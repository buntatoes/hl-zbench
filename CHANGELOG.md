# Changelog

## [Unreleased]

### Added
- Added `hltensor` (`../hltensor`) dependency in [h.toml](h.toml) and tensor benchmark module [src/tensor_bench.hln](src/tensor_bench.hln) (re-exported via [src/lib.hln](src/lib.hln)).
- Added deterministic tensor corpus generators (`make_bf16_dense_corpus`, `make_bf16_sparse_corpus`, `make_fp16_corpus`, `make_fp32_corpus`) and lossless tensor compression benchmarks comparing `hltensor` `HLT1` (`-T1` and multi-threaded `PlanePool`), `hlz` raw, and `hltensor` multi-threaded byte-plane splitting (`PlanePool`: `bf16_split`, `fp16_split`, `fp32_split`) + `hlz` (`run_hlt1_bench`, `run_plane_hlz_bench`).
- Added quantization, accuracy, `GEMV` (`M=1`), and batched `GEMM` (`M=batch`) benchmarks (`run_quant_matrix_suite`) across `FP32`, `Q8_0`, `Q8_K`, `Q8_K_REP`, `Q4_0`, `Q4_K`, and `Q4_K_REP` (`repack` timings, `w_cos`/`w_rmse`/`y_cos`, effective bandwidth `GB/s`, `GFLOP/s`, and `--scaling` thread sweeps), plus `run_dram_gemv_suite` for L3-bust (`>192 MiB`) cold-DRAM streaming GEMV sweeps.
- Defaulted `x86_64` Makefile builds to `HLC_CPU=x86-64-v3`, added `--suite <zip|tensor|all>`, `--tensor`, `--zip`, `--shape <RxC>`, `--batch <M>`, external `lz4` detection in `--vs`, and automatic `.safetensors` checkpoint benchmarking (`inspect`, `pack-st`, `unpack-st`, `eval-st`) when passing `.safetensors` files.
- Streamlined [README.md](README.md) into a static overview linking to [BENCHMARKS.md](BENCHMARKS.md) and [CHANGELOG.md](CHANGELOG.md), and moved full recorded results into [BENCHMARKS.md](BENCHMARKS.md).
- Added unit tests in [tests/zbench_test.hln](tests/zbench_test.hln) covering tensor corpora, `HLT1` (`1T` and `MT`), `plane+hlz` round-trips, `run_quant_matrix_suite`, and `run_dram_gemv_suite`.

### Verification & Recorded Suite Summary
See [BENCHMARKS.md](BENCHMARKS.md) for complete tables across `hl-zbench --zip` and `hl-zbench --tensor` (`AMD Ryzen 9 7950X`, `hlc 0.3.3 -O3 --cpu x86-64-v3`, `make test`: `2 passed, 0 failed (29 checks)`):
- **Lossless Tensor Compression (`8,388,608 B` per corpus, `-T32`):**
  - `bf16-dense`: `hltensor HLT1 -T1` `5,523,433 B` (`65.8%`, `491.9 MB/s` / `1626.4 MB/s`), `hltensor HLT1 -T32` `5,523,842 B` (`65.8%`, `4235.6 MB/s` / `9590.6 MB/s`; `-T8` unpack `11152.3 MB/s`) vs `zstd -1` `6,524,139 B` (`77.8%`) and `bzip2 -9` `5,798,263 B` (`69.1%`).
  - `bf16-sparse` (`50%` zero blocks): `hltensor HLT1 -T32` `2,778,455 B` (`33.1%`, `5143.5 MB/s` / `8299.0 MB/s`; `-T16` `7382.8 MB/s` / `15552.1 MB/s`) vs `zstd -1` `3,340,937 B` (`39.8%`).
- **L3-Cached Quantization & Matmul (`4096x4096`, `batch=8`, `-T32`):**
  - `Q8_K` (`19,136,512 B`, `57.0%` of BF16): `GEMV 0.08 ms (237.19 GB/s)`, `GEMM M=8 0.18 ms (1463.3 GF/s)`.
  - `Q8_K_REP` (`17,039,360 B`, `50.8%` of BF16, `502 us` MT repack): `GEMV 0.07 ms (235.39 GB/s)`, `GEMM M=8 0.19 ms (1398.8 GF/s)`.
  - `Q4_K` (`9,437,184 B`, `28.1%` of BF16): `GEMV 0.07 ms (126.35 GB/s; -T8 200.37 GB/s)`, `GEMM M=8 0.21 ms (1253.5 GF/s)`.
  - `Q4_K_REP` (`10,485,760 B`, `31.3%` of BF16, `621 us` MT repack): `GEMV 0.07 ms (148.96 GB/s; -T8 221.33 GB/s)`, `GEMM M=8 0.20 ms (1318.7 GF/s; -T16 0.17 ms)`.
- **Cold-DRAM Streaming GEMV Sweep (`22 x 4096x4096`, `198-401.5 MiB`, `-T32`):**
  - `Q8_K` (`401.50 MiB`): `7.21 ms` (`0.33 ms/layer`, `54.39 GB/s`)
  - `Q8_K_REP` (`357.50 MiB`): `6.52 ms` (`0.30 ms/layer`, `53.52 GB/s`)
  - `Q4_K` (`198.00 MiB`): `3.99 ms` (`0.18 ms/layer`, `48.47 GB/s`)
  - `Q4_K_REP` (`220.00 MiB`): `4.38 ms` (`0.20 ms/layer`, `49.02 GB/s`)

## 0.1.0

- Changed project license from MIT to MIT-CMU ([LICENSE](LICENSE)).
- Initial release of `hl-zbench` CLI and H benchmark library (`src/lib.hln`).
- Added synthetic entropy-class corpus generators (`text`, `elf-x86`, `telemetry`, `random`) and file loader.
- Added adaptive multi-iteration `run_bench` API with `memcmp` verification, `-T` thread scaling (`--scaling`), and optional system tool comparisons (`--vs`).
- Added unit tests in `tests/zbench_test.hln`.
