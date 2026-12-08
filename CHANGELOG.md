# Changelog

## [Unreleased]

- Changed project license from MIT to MIT-CMU ([LICENSE](LICENSE)).

## 0.1.0

- Initial MIT-licensed release of `hl-zbench` CLI and H benchmark library (`src/lib.hln`).
- Added synthetic entropy-class corpus generators (`text`, `elf-x86`, `telemetry`, `random`) and file loader.
- Added adaptive multi-iteration `run_bench` API with `memcmp` verification, `-T` thread scaling (`--scaling`), and optional system tool comparisons (`--vs`).
- Added unit tests in `tests/zbench_test.hln`.
