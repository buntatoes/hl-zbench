# hl-zbench

[![License: MIT-CMU](https://img.shields.io/badge/License-MIT--CMU-yellow.svg)](LICENSE)

Benchmark library and CLI tool in **H** for [buntatoes/hl-zip](https://github.com/buntatoes/hl-zip) (`hlz`) and [buntatoes/hltensor](https://github.com/buntatoes/hltensor).

> [!NOTE]
> **Developer's Note:** AI was used throughout this project for coding/development.

`hl-zbench` provides deterministic compression and tensor corpus generators, adaptive multi-iteration timing with `memcmp` round-trip verification, quantization and matmul benchmarks (`FP32`, `Q8_0`, `Q8_K`, `Q8_K_REP`, `Q4_0`, `Q4_K`, `Q4_K_REP`), L3-cached and cold-DRAM sweeps, worker-thread scaling sweeps (`--scaling`), `.safetensors` checkpoint checks, and side-by-side external CLI comparisons (`--vs` against installed `zstd`, `lz4`, `gzip`, `bzip2`, and `xz`).

## How to Install

Requires the [H toolchain](https://github.com/buntatoes/h-lang) (`hlc` and `hlpkg`, `v0.3.3+`). Depends on `hl-zip` (`hl_zip`) and `hltensor`.

Add `hl-zbench` as a library dependency (module name `hl_zbench` in H imports):

```sh
hlpkg pin buntatoes/hl-zbench@v0.2.0 --name hl_zbench
hlpkg sync
```

Or declare it in `h.toml`:

```toml
[dependencies]
hl_zbench = { github = "buntatoes/hl-zbench", tag = "v0.2.0" }
```

Install the standalone `hl-zbench` CLI binary into `~/.local/bin`:

```sh
hlpkg install buntatoes/hl-zbench@v0.2.0 --name hl-zbench
```

Manual page: `man 3 hl-zbench` (`man/man3/hl-zbench.3`).

[src/lib.hln](src/lib.hln) exports:

- General corpora & `hlz` runner: `make_text_corpus`, `make_elf_corpus`, `make_telemetry_corpus`, `make_random_corpus`, `read_corpus_file`, `run_bench`
- Tensor corpora & `hltensor` runners: `make_bf16_dense_corpus`, `make_bf16_sparse_corpus`, `make_fp16_corpus`, `make_fp32_corpus`, `run_hlt1_bench`, `run_plane_hlz_bench`, `run_quant_matrix_suite`, `run_dram_gemv_suite`
- Utilities: `detect_cpus`, `parse_levels_arg`, `fmt_fixed1`, `fmt_fixed2`, `fmt_fixed4`, `fmt_pct`, `fmt_mbs`, `fmt_gbs`

## Building & Running

Requires `hlc` (`v0.3.3+`), `../hl-zip`, and `../hltensor` (or synced `hlpkg` dependencies):

```sh
make build
make test
make install   # installs hl-zbench into ~/.local/bin/hl-zbench
```

```sh
hl-zbench                                            # run zip + tensor suites (4 MiB corpora)
hl-zbench --zip -L all -s 8 --scaling                # hl-zip levels 1..9 with thread scaling
hl-zbench --tensor --vs --scaling -s 8 --shape 4096x4096 -T 32
hl-zbench --vs large_file.bin                        # benchmark a file against system tools
hl-zbench path/to/model.safetensors                  # inspect, pack/unpack HLT1, and eval-st
```

## Benchmarks & Release History

- Recorded compression, tensor, matmul, thread-scaling, and cold-DRAM results live in [BENCHMARKS.md](BENCHMARKS.md).
- Version history and release notes live in [CHANGELOG.md](CHANGELOG.md).

## License

MIT-CMU License. See [LICENSE](LICENSE).
