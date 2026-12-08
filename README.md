# hl-zbench

Benchmark library and CLI tool in **H** for [buntatoes/hl-zip](https://github.com/buntatoes/hl-zip) (`hlz`).

`hl-zbench` provides deterministic corpus generators, adaptive multi-iteration in-memory timing with byte-exact round-trip verification, worker-thread scaling sweeps (`--scaling`), and optional side-by-side external CLI checks (`--vs` against installed `zstd`, `gzip`, `bzip2`, and `xz`).

## Library Usage (`hlpkg`)

```sh
hlpkg pin buntatoes/hl-zbench@v0.1.0
```

[src/lib.hln](src/lib.hln) exports:

- `make_text_corpus`, `make_elf_corpus`, `make_telemetry_corpus`, `make_random_corpus`, `read_corpus_file`
- `run_bench(data, level, threads, filter_override, min_iters) -> Result[BenchStats, String]`
- `detect_cpus`, `parse_levels_arg`, `fmt_fixed1`, `fmt_pct`, `fmt_mbs`

## Building & Running

Requires `hlc` (`v0.3.3+`) and `../hl-zip` (or synced `hlpkg` dependency).

```sh
make build
make test
make install   # installs hl-zbench into ~/.local/bin/hl-zbench
```

```sh
hl-zbench                         # benchmark built-in 4 MiB corpora
hl-zbench -L all -s 8 --scaling   # all levels 1..9 with thread scaling sweep
hl-zbench --vs large_file.bin     # benchmark a real file against system tools
```

## Recorded Results (AMD Ryzen 9 7950X, 32 threads)

End-to-end CLI benchmarks on real corpora compare `hlz`, `lz4`, `zstd`, `gzip`, `brotli`, `bzip2`, and `xz`:

### `/usr/lib/libLLVM.so.23.1` (`164.67 MiB` ELF Shared Library)

| Tool | Size (B) | Ratio | Comp (MB/s) | Dec (MB/s) |
| :--- | ---: | ---: | ---: | ---: |
| `hlz -1 -T32` | 65,099,978 | 37.70% | 1,018.7 | 1,700.7 |
| `hlz -5 -T32` | 53,339,295 | 30.89% | 404.5 | 1,815.6 |
| `hlz -9 -T32` | 51,163,894 | 29.63% | 33.1 | 1,686.1 |
| `lz4 -1` | 85,718,807 | 49.64% | 2,102.1 | 2,110.3 |
| `lz4 -9` | 68,571,946 | 39.71% | 618.9 | 1,849.8 |
| `zstd -1 -T32` | 65,235,268 | 37.78% | 2,535.7 | 1,626.5 |
| `zstd -3 -T32` | 57,359,503 | 33.22% | 1,604.3 | 1,496.4 |
| `zstd -9 -T32` | 51,145,825 | 29.62% | 401.9 | 1,499.7 |
| `zstd -19 -T32` | 44,280,493 | 25.65% | 13.3 | 1,206.9 |
| `gzip -1` | 64,993,042 | 37.64% | 144.1 | 358.6 |
| `gzip -6` | 58,923,365 | 34.13% | 39.1 | 414.9 |
| `brotli -4` | 56,402,628 | 32.67% | 119.5 | 507.7 |
| `bzip2 -9` | 53,143,223 | 30.78% | 27.0 | 54.5 |
| `xz -6 -T32` | 41,138,524 | 23.83% | 19.4 | 682.7 |

### `/usr/include` Tar Archive (`409.46 MiB`)

| Tool | Size (B) | Ratio | Comp (MB/s) | Dec (MB/s) |
| :--- | ---: | ---: | ---: | ---: |
| `hlz -1 -T32` | 82,238,977 | 19.15% | 1,219.5 | 2,037.7 |
| `hlz -5 -T32` | 59,682,794 | 13.90% | 715.4 | 2,237.6 |
| `hlz -9 -T32` | 55,564,935 | 12.94% | 96.4 | 2,122.0 |
| `lz4 -1` | 105,774,474 | 24.64% | 2,568.9 | 2,515.0 |
| `lz4 -9` | 78,882,967 | 18.37% | 1,136.3 | 2,612.7 |
| `zstd -1 -T32` | 71,651,351 | 16.69% | 3,428.4 | 2,186.8 |
| `zstd -3 -T32` | 64,337,948 | 14.98% | 2,253.5 | 2,166.3 |
| `zstd -9 -T32` | 53,916,137 | 12.56% | 988.6 | 2,395.9 |
| `zstd -19 -T32` | 46,804,653 | 10.90% | 35.3 | 2,293.4 |
| `gzip -1` | 84,550,659 | 19.69% | 295.6 | 656.0 |
| `gzip -6` | 66,581,264 | 15.51% | 87.6 | 786.9 |
| `brotli -4` | 58,542,522 | 13.64% | 194.5 | 1,013.8 |
| `bzip2 -9` | 51,245,874 | 11.94% | 25.2 | 88.9 |
| `xz -6 -T32` | 46,408,360 | 10.81% | 72.5 | 1,683.7 |

*(Note: `zstd -19`, `gzip`, `brotli`, `bzip2`, and `xz` baseline rows were captured in the initial `compare.sh` run on the same machine prior to adding `hlz` bit-packed offset slots.)*

### Thread Scaling (`hl-zbench -L 1 --scaling /usr/lib/libLLVM.so.23.1`)

| Threads | `hlz -1` Comp | `hlz -1` Dec | `hlz -5` Comp | `hlz -5` Dec |
| :--- | ---: | ---: | ---: | ---: |
| 1 | 131.5 MB/s | 248.3 MB/s | 51.2 MB/s | 264.3 MB/s |
| 2 | 270.5 MB/s | 494.9 MB/s | 98.3 MB/s | 527.1 MB/s |
| 4 | 506.9 MB/s | 980.6 MB/s | 187.2 MB/s | 1038.1 MB/s |
| 8 | 907.8 MB/s | 1907.8 MB/s | 337.4 MB/s | 2000.2 MB/s |
| 16 | 1505.3 MB/s | 3593.7 MB/s | 591.5 MB/s | 3735.4 MB/s |
| 32 | 1966.8 MB/s | 5399.0 MB/s | 620.2 MB/s | 5471.6 MB/s |

## License

MIT-CMU License. See [LICENSE](LICENSE).
