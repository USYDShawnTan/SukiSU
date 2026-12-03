# Upstream provenance

This module builds `thermalctl` from:

- Project: https://github.com/MiChongs/MiThermalScheduler
- Upstream version: `v2.4.0`
- License: GNU GPL v3.0
- Reused component: `thermalctl/src/joyose.rs` and its CLI/config dependencies.

The GitHub Actions workflow checks out the upstream tag and changes only these path constants in `thermalctl/src/paths.rs`:

- `/data/adb/mi_thermal_m3` → `/data/adb/xiaotan_gaming_thermal`
- `/data/adb/modules/mi_thermal_m3/module.prop` → `/data/adb/modules/xiaotan_gaming_thermal/module.prop`

The module intentionally calls only `thermalctl joyose apply/status/restore`. It does not run the upstream thermal scheduler daemon or alter `mi_thermald` configuration.

See the upstream repository for the complete corresponding source and license.

Build-time source patch: only runtime data/module path constants in `thermalctl/src/paths.rs` are changed. The upstream Joyose transformation is otherwise kept intact, so global and per-game FPS temperature tables are processed. The module's Joyose configuration sets `cpuMode` to `stock`, preserving Joyose CPU caps.
