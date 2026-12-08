# hl-zbench Benchmarks

All measurements on this page were recorded with `./build/hl-zbench` (`0.2.0`) compiled with `hlc 0.3.3` (`-O3 --cpu x86-64-v3`).

## Test Environment

- **CPU:** AMD Ryzen 9 7950X (16 cores / 32 threads, `64 MiB` L3 cache across 2 CCDs)
- **OS:** Linux (`x86_64`)
- **Compiler:** `hlc 0.3.3` (`-O3 --cpu x86-64-v3`)
- **External CLI comparison tools (`--vs`):** `zstd v1.6.0`, `lz4 v1.11.1`, `gzip 1.15`, `bzip2 1.0.8`, `xz` (`XZ Utils`)
- **Test suite:** `make test` -> `2 passed, 0 failed (29 checks)`

---

## 1. General Compression Suite (`hl-zbench --zip`)

Command: `./build/hl-zbench --zip --vs --scaling -L 1,5,9 -s 8 -T 32` (`8 MiB` synthetic `text`, `elf-x86`, and `telemetry` corpora; `4 MiB` `random` corpus):

### 1.1 Corpus Comparison (`-T32` for `hlz`, `--vs` for external CLI tools)

| Corpus | Codec | Size (B) | Ratio | Comp Speed | Dec Speed |
| :--- | :--- | ---: | ---: | ---: | ---: |
| `text` (`8 MiB`) | `hlz -1 -T32` | 475,068 | 5.7% | 2,877.4 MB/s | 2,680.5 MB/s |
| `text` (`8 MiB`) | `hlz -5 -T32` | 428,908 | 5.1% | 2,063.7 MB/s | 2,561.4 MB/s |
| `text` (`8 MiB`) | `hlz -9 -T32` | 404,000 | 4.8% | 263.7 MB/s | 2,364.8 MB/s |
| `text` (`8 MiB`) | `zstd -1` | 379,323 | 4.5% | 1,111.2 MB/s | 1,290.9 MB/s |
| `text` (`8 MiB`) | `zstd -3` | 419,692 | 5.0% | 609.9 MB/s | 1,529.8 MB/s |
| `text` (`8 MiB`) | `zstd -9` | 384,154 | 4.6% | 195.4 MB/s | 1,187.8 MB/s |
| `text` (`8 MiB`) | `lz4 -1` | 689,607 | 8.2% | 1,759.4 MB/s | 1,004.7 MB/s |
| `text` (`8 MiB`) | `gzip -1` | 505,599 | 6.0% | 717.9 MB/s | 1,234.8 MB/s |
| `text` (`8 MiB`) | `gzip -6` | 427,174 | 5.1% | 327.6 MB/s | 1,240.7 MB/s |
| `text` (`8 MiB`) | `bzip2 -9` | 287,059 | 3.4% | 11.5 MB/s | 75.4 MB/s |
| `text` (`8 MiB`) | `xz -6` | 352,448 | 4.2% | 17.4 MB/s | 520.8 MB/s |
| `elf-x86` (`8 MiB`) | `hlz -1 -T32` | 2,539,014 | 30.3% | 1,922.4 MB/s | 2,335.7 MB/s |
| `elf-x86` (`8 MiB`) | `hlz -5 -T32` | 1,738,398 | 20.7% | 1,274.3 MB/s | 2,459.1 MB/s |
| `elf-x86` (`8 MiB`) | `hlz -9 -T32` | 1,789,977 | 21.3% | 181.9 MB/s | 2,376.4 MB/s |
| `elf-x86` (`8 MiB`) | `zstd -1` | 3,676,648 | 43.8% | 766.5 MB/s | 914.1 MB/s |
| `elf-x86` (`8 MiB`) | `zstd -3` | 3,386,542 | 40.4% | 264.8 MB/s | 1,106.0 MB/s |
| `elf-x86` (`8 MiB`) | `lz4 -1` | 5,029,002 | 60.0% | 746.7 MB/s | 640.5 MB/s |
| `elf-x86` (`8 MiB`) | `xz -6` | 2,981,980 | 35.5% | 5.7 MB/s | 127.7 MB/s |
| `telemetry` (`8 MiB`) | `hlz -1 -T32` | 2,430,412 | 29.0% | 1,616.5 MB/s | 2,253.8 MB/s |
| `telemetry` (`8 MiB`) | `hlz -5 -T32` | 2,141,884 | 25.5% | 574.9 MB/s | 2,114.3 MB/s |
| `telemetry` (`8 MiB`) | `hlz -9 -T32` | 2,065,013 | 24.6% | 99.8 MB/s | 2,094.8 MB/s |
| `telemetry` (`8 MiB`) | `zstd -9` | 5,056,146 | 60.3% | 76.1 MB/s | 715.1 MB/s |
| `telemetry` (`8 MiB`) | `lz4 -1` | 7,345,339 | 87.6% | 670.3 MB/s | 640.0 MB/s |
| `telemetry` (`8 MiB`) | `xz -6` | 2,315,056 | 27.6% | 5.5 MB/s | 102.2 MB/s |
| `random` (`4 MiB`) | `hlz -1 -T32` | 4,194,536 | 100.0% | 950.6 MB/s | 2,370.9 MB/s |
| `random` (`4 MiB`) | `zstd -1` | 4,194,414 | 100.0% | 639.7 MB/s | 1,139.0 MB/s |
| `random` (`4 MiB`) | `lz4 -1` | 4,194,323 | 100.0% | 778.0 MB/s | 547.8 MB/s |

### 1.2 Thread Scaling (`hlz -1` and `hlz -5`)

| Threads | `text` `-1` (C / D) | `text` `-5` (C / D) | `elf-x86` `-1` (C / D) | `elf-x86` `-5` (C / D) | `telemetry` `-1` (C / D) | `telemetry` `-5` (C / D) |
| ---: | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | 437.1 / 569.0 MB/s | 225.9 / 573.9 MB/s | 237.9 / 417.8 MB/s | 114.6 / 488.2 MB/s | 163.8 / 328.4 MB/s | 41.0 / 338.8 MB/s |
| 2 | 793.1 / 1,014.7 MB/s | 403.8 / 1,029.5 MB/s | 440.3 / 708.0 MB/s | 193.9 / 842.6 MB/s | 296.6 / 591.3 MB/s | 79.2 / 616.5 MB/s |
| 4 | 1,359.0 / 1,727.8 MB/s | 681.9 / 1,747.9 MB/s | 804.7 / 1,256.7 MB/s | 381.0 / 1,527.1 MB/s | 552.7 / 956.4 MB/s | 155.1 / 1,011.9 MB/s |
| 8 | 2,116.5 / 2,588.3 MB/s | 977.8 / 2,573.3 MB/s | 1,314.2 / 1,966.0 MB/s | 575.7 / 2,249.3 MB/s | 962.5 / 1,532.6 MB/s | 284.3 / 1,629.1 MB/s |
| 16 | 2,648.1 / 2,904.1 MB/s | 1,611.0 / 2,946.5 MB/s | 1,796.6 / 2,400.5 MB/s | 1,052.3 / 2,691.8 MB/s | 1,473.2 / 2,047.0 MB/s | 469.1 / 2,070.4 MB/s |
| 32 | 2,677.9 / 2,484.2 MB/s | 2,013.8 / 2,450.1 MB/s | 1,922.4 / 2,385.2 MB/s | 1,255.1 / 2,425.8 MB/s | 1,615.2 / 2,140.9 MB/s | 599.5 / 2,095.9 MB/s |

---

## 2. Tensor Suite (`hl-zbench --tensor`)

Command: `./build/hl-zbench --tensor --vs --scaling -s 8 --shape 4096x4096 -T 32`

### 2.1 Lossless Tensor Corpora (`8,388,608 B` per corpus)

| Corpus | Codec | Size (B) | Ratio | Comp Speed | Dec Speed |
| :--- | :--- | ---: | ---: | ---: | ---: |
| `bf16-dense` | `hltensor HLT1 -T1` | 5,523,433 | 65.8% | 491.9 MB/s | 1,626.4 MB/s |
| `bf16-dense` | `hltensor HLT1 -T32` | 5,523,842 | 65.8% | 4,235.6 MB/s | 9,590.6 MB/s |
| `bf16-dense` | `split+hlz -1 -T32` | 6,084,807 | 72.5% | 1,445.8 MB/s | 1,963.1 MB/s |
| `bf16-dense` | `split+hlz -5 -T32` | 5,837,075 | 69.6% | 486.6 MB/s | 1,997.3 MB/s |
| `bf16-dense` | `hlz -1 -T32` | 6,523,618 | 77.8% | 1,521.3 MB/s | 2,315.8 MB/s |
| `bf16-dense` | `zstd -1` | 6,524,139 | 77.8% | 862.3 MB/s | 1,054.6 MB/s |
| `bf16-dense` | `zstd -9` | 6,464,319 | 77.1% | 98.9 MB/s | 730.6 MB/s |
| `bf16-dense` | `lz4 -1` | 8,388,631 | 100.0% | 1,052.4 MB/s | 751.9 MB/s |
| `bf16-dense` | `gzip -6` | 6,642,321 | 79.2% | 15.9 MB/s | 249.5 MB/s |
| `bf16-dense` | `bzip2 -9` | 5,798,263 | 69.1% | 20.6 MB/s | 32.6 MB/s |
| `bf16-dense` | `xz -6` | 5,934,880 | 70.7% | 3.9 MB/s | 64.3 MB/s |
| `bf16-sparse` (`50%` zero blocks) | `hltensor HLT1 -T1` | 2,778,048 | 33.1% | 1,125.0 MB/s | 2,982.7 MB/s |
| `bf16-sparse` (`50%` zero blocks) | `hltensor HLT1 -T32` | 2,778,455 | 33.1% | 5,143.5 MB/s | 8,299.0 MB/s |
| `bf16-sparse` (`50%` zero blocks) | `split+hlz -1 -T32` | 3,364,938 | 40.1% | 1,723.4 MB/s | 2,123.5 MB/s |
| `bf16-sparse` (`50%` zero blocks) | `split+hlz -5 -T32` | 3,164,540 | 37.7% | 728.7 MB/s | 2,145.6 MB/s |
| `bf16-sparse` (`50%` zero blocks) | `zstd -1` | 3,340,937 | 39.8% | 875.7 MB/s | 1,209.1 MB/s |
| `bf16-sparse` (`50%` zero blocks) | `bzip2 -9` | 2,977,355 | 35.5% | 37.9 MB/s | 58.4 MB/s |
| `bf16-sparse` (`50%` zero blocks) | `xz -6` | 3,134,624 | 37.4% | 6.0 MB/s | 112.7 MB/s |
| `fp16-dense` | `split+hlz -1 -T32` | 7,090,627 | 84.5% | 1,232.4 MB/s | 2,097.3 MB/s |
| `fp16-dense` | `hlz -1 -T32` | 7,687,046 | 91.6% | 1,611.5 MB/s | 2,318.9 MB/s |
| `fp16-dense` | `zstd -9` | 7,695,562 | 91.7% | 315.8 MB/s | 836.4 MB/s |
| `fp32-dense` | `split+hlz -5 -T32` | 7,232,822 | 86.2% | 460.9 MB/s | 2,015.8 MB/s |
| `fp32-dense` | `hlz -1 -T32` | 7,717,911 | 92.0% | 1,562.7 MB/s | 2,230.0 MB/s |
| `fp32-dense` | `zstd -9` | 7,754,900 | 92.4% | 350.9 MB/s | 910.8 MB/s |

#### Tensor Lossless Thread Scaling

| Threads | `bf16-dense` `HLT1` | `bf16-dense` `split+hlz -1` | `bf16-sparse` `HLT1` | `fp16-dense` `split+hlz -1` | `fp32-dense` `split+hlz -1` |
| ---: | :--- | :--- | :--- | :--- | :--- |
| 1 | 590.0 / 1,633.7 MB/s | 159.3 / 327.8 MB/s | 1,130.5 / 2,976.3 MB/s | 144.8 / 401.9 MB/s | 148.6 / 428.8 MB/s |
| 2 | 1,049.0 / 3,217.1 MB/s | 285.7 / 571.7 MB/s | 2,022.8 / 5,596.9 MB/s | 251.3 / 726.1 MB/s | 279.5 / 752.5 MB/s |
| 4 | 2,049.7 / 5,942.0 MB/s | 499.2 / 961.6 MB/s | 3,766.9 / 9,694.0 MB/s | 472.4 / 1,278.8 MB/s | 472.8 / 1,152.4 MB/s |
| 8 | 3,698.6 / 11,152.3 MB/s | 800.6 / 1,489.9 MB/s | 6,583.9 / 15,017.6 MB/s | 778.2 / 1,755.2 MB/s | 781.1 / 1,451.6 MB/s |
| 16 | 4,468.1 / 11,001.4 MB/s | 1,378.4 / 2,148.1 MB/s | 7,382.8 / 15,552.1 MB/s | 1,101.4 / 2,429.4 MB/s | 1,153.8 / 1,948.5 MB/s |
| 32 | 4,483.5 / 9,927.1 MB/s | 1,439.5 / 1,980.1 MB/s | 5,163.6 / 11,689.7 MB/s | 1,251.1 / 2,112.0 MB/s | 1,259.7 / 2,015.6 MB/s |

---

### 2.2 L3-Cached Quantization, GEMV (`M=1`), & Batched GEMM (`M=8`)

Matrix shape: `4096x4096` (`16,777,216` weights; `9.0-64.0 MiB`, resident inside `64 MiB` L3 cache across iterations). `Q8_K_REP` and `Q4_K_REP` report online repack timings in the `Quant/Repack` column:

| Format | Size (B) | vs BF16 | Quant/Repack (`1T` / `32T`) | `w_cos` | `w_rmse` | `y_cos` | GEMV `1T` | GEMV `32T` (BW) | GEMM `M=8` `32T` |
| :--- | ---: | ---: | :--- | ---: | ---: | ---: | ---: | ---: | ---: |
| `FP32` | 67,108,864 | 200.0% | - | 1.0000 | 0.0000 | 1.0000 | 2.36 ms | 0.63 ms (`99.14 GB/s`) | 1.45 ms (`185.1 GF/s`) |
| `Q8_0` | 18,874,368 | 56.3% | 9,339 us / 1,379 us | 1.0000 | 0.0015 | 1.0000 | 0.55 ms | 0.08 ms (`215.43 GB/s`) | 0.36 ms (`751.2 GF/s`) |
| `Q8_K` | 19,136,512 | 57.0% | 18,054 us / 1,509 us | 1.0000 | 0.0018 | 1.0000 | 0.27 ms | 0.08 ms (`237.19 GB/s`) | 0.18 ms (`1463.3 GF/s`) |
| `Q8_K_REP` | 17,039,360 | 50.8% | 3,375 us / 502 us | 1.0000 | 0.0018 | 1.0000 | 0.23 ms | 0.07 ms (`235.39 GB/s`) | 0.19 ms (`1398.8 GF/s`) |
| `Q4_0` | 10,485,760 | 31.3% | 4,629 us / 1,263 us | 0.9956 | 0.0265 | 0.9954 | 0.66 ms | 0.09 ms (`111.38 GB/s`) | 0.39 ms (`685.7 GF/s`) |
| `Q4_K` | 9,437,184 | 28.1% | 7,782 us / 1,087 us | 0.9971 | 0.0217 | 0.9968 | 0.28 ms | 0.07 ms (`126.35 GB/s`) | 0.21 ms (`1253.5 GF/s`) |
| `Q4_K_REP` | 10,485,760 | 31.3% | 436 us / 621 us | 0.9971 | 0.0217 | 0.9968 | 0.26 ms | 0.07 ms (`148.96 GB/s`) | 0.20 ms (`1318.7 GF/s`) |

#### GEMV / GEMM Thread Scaling (`4096x4096`, `batch=8`)

| Threads | `Q8_0` GEMV | `Q4_K` GEMV | `Q4_K` GEMM `M=8` | `Q4_K_REP` GEMV | `Q4_K_REP` GEMM `M=8` |
| ---: | :--- | :--- | ---: | :--- | ---: |
| 1 | 0.54 ms (`32.71 GB/s`) | 0.27 ms (`32.93 GB/s`) | 1.60 ms | 0.22 ms (`44.23 GB/s`) | 1.32 ms |
| 2 | 0.27 ms (`65.52 GB/s`) | 0.14 ms (`63.25 GB/s`) | 0.81 ms | 0.12 ms (`80.83 GB/s`) | 0.66 ms |
| 4 | 0.14 ms (`124.63 GB/s`) | 0.08 ms (`116.72 GB/s`) | 0.42 ms | 0.06 ms (`151.95 GB/s`) | 0.35 ms |
| 8 | 0.08 ms (`225.28 GB/s`) | 0.04 ms (`200.37 GB/s`) | 0.22 ms | 0.04 ms (`221.33 GB/s`) | 0.19 ms |
| 16 | 0.07 ms (`263.87 GB/s`) | 0.05 ms (`192.95 GB/s`) | 0.21 ms | 0.04 ms (`220.55 GB/s`) | 0.17 ms |
| 32 | 0.08 ms (`210.95 GB/s`) | 0.07 ms (`117.20 GB/s`) | 0.20 ms | 0.07 ms (`140.07 GB/s`) | 0.19 ms |

---

### 2.3 Cold-DRAM Streaming GEMV Sweep (`22 x 4096x4096`, `198-401.5 MiB`)

Streaming `22` separate `4096x4096` layers overflows the `64 MiB` L3 cache (`>3x` L3 capacity) so every layer streams from dual-channel DDR5 DRAM (`-T32`):

| Format | Layer Size (B) | Total Working Set | Pass Time (`22` layers) | Per-Layer | Sustained DRAM BW |
| :--- | ---: | ---: | ---: | ---: | ---: |
| `Q8_K` | 19,136,512 | 401.50 MiB | 7.21 ms | 0.33 ms | 54.39 GB/s |
| `Q8_K_REP` | 17,039,360 | 357.50 MiB | 6.52 ms | 0.30 ms | 53.52 GB/s |
| `Q4_K` | 9,437,184 | 198.00 MiB | 3.99 ms | 0.18 ms | 48.47 GB/s |
| `Q4_K_REP` | 10,485,760 | 220.00 MiB | 4.38 ms | 0.20 ms | 49.02 GB/s |
