# Xiaotan Gaming Thermal — Joyose FPS only

A minimal manager-installable module for Xiaomi / HyperOS devices. It uses the Joyose configuration transformation from [MiThermalScheduler](https://github.com/MiChongs/MiThermalScheduler) and intentionally changes only the temperature-based game FPS throttling policy.

## Target

- Primary target: Xiaomi 14 Ultra (`aurora`)
- ROM: HyperOS 4.0
- Root manager: SukiSU / compatible KernelSU-family manager
- Architecture: arm64
- Upstream implementation baseline: MiThermalScheduler v2.4.0

## What it changes

- Joyose global FPS temperature tables (`dynamic_fps_global`).
- Per-game FPS temperature tables, including Honor of Kings (`SGAME`).
- Joyose `PID_*` temperature-based FPS control entries.
- Uses the upstream `fpsMode = off` transformation across Joyose game FPS policies.
- Backs up the original `booster_config` row and restores it when the module is removed.

**Scope:** this is now a global Joyose FPS policy change. Other games using Joyose's global/per-game FPS thermal policy may also be affected.

## What it deliberately does NOT change

- `mi_thermald` thermal configuration.
- Joyose CPU frequency caps (`cpuMode = stock`).
- CPU / GPU / NPU frequency caps.
- Battery, charging, BCL, sensor or SoC thermal protection.
- Display thermal refresh-rate policy.
- Joyose game CPU frequency caps (`cpuMode = stock`).

This build applies the upstream Joyose FPS transformation to global FPS temperature tables and per-game FPS policies. Other games using those Joyose policies may also be affected. CPU frequency caps remain at their official values. It does not make the device capable of sustaining 120 FPS when the SoC is thermally saturated. Hardware thermal protection remains active.

## Install

Install the ZIP through the SukiSU manager's **Modules → Install from local storage** flow, then reboot. Do not flash this ZIP in TWRP / custom Recovery.

The module waits for Android and Joyose to start, then applies the policy. It rechecks periodically because Joyose cloud synchronization may replace its local configuration.

## Verify

Run as root:

```sh
/data/adb/modules/xiaotan_gaming_thermal/bin/thermalctl joyose status
```

The status should show the Joyose policy as injected and active. Check the module log:

```sh
logcat -d -s XiaotanGamingThermal
```

Then force-stop and relaunch Honor of Kings:

```sh
am force-stop com.tencent.tmgp.sgame
```

Compare sustained FPS and temperatures with the module disabled.

## Restore / uninstall

Uninstall the module through SukiSU. The uninstall script calls `thermalctl joyose restore`, which restores the backed-up official Joyose `booster_config` row and restarts Joyose. **Before merely disabling the module across a reboot, run the manual restore command first**: a disabled module's `service.sh` will not run on the next boot, so its already-injected Joyose row would otherwise remain in the database.

If the module is disabled rather than uninstalled, re-enable it to resume the policy. For a manual restore while the module is enabled:

```sh
su -c /data/adb/modules/xiaotan_gaming_thermal/bin/thermalctl joyose restore
```

Do not run this module at the same time as the full MiThermalScheduler module: both manage the same Joyose `booster_config` row and can overwrite each other's changes.

## Important compatibility note

This module reuses the upstream MiThermalScheduler v2.4.0 `thermalctl` Joyose implementation, with its module/data paths patched for this module. The binary is built from the upstream source in GitHub Actions. The upstream project reports Xiaomi 14 Ultra / HyperOS 4.0 validation, but this minimal packaging is a separate build and must be tested on the target device before daily use.

If the Joyose database schema or HyperOS build changes, the tool may fail. It must fail without deleting unknown database rows. Keep the original backup and verify the status after installation.

## License and attribution

The included `thermalctl` binary is built from [MiChongs/MiThermalScheduler](https://github.com/MiChongs/MiThermalScheduler), licensed under GPL-3.0. This derivative build remains under GPL-3.0. The build workflow pins upstream tag `v2.4.0` and changes only runtime data/module path constants.
