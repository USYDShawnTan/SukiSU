# Xiaotan HyperOS Game Speed

Enables the HyperOS game launch / splash-screen speed-up feature using two system properties.

## Tested device

- Device: Xiaomi 14 Ultra
- ROM: HyperOS 4.0
- Root manager: SukiSU (user-reported environment)
- Manual test: changing `debug.game.video.speed` from `false` to `true` with `setprop`, then force-stopping and relaunching Honor of Kings, enabled the faster TIMI launch sequence.

## Properties

```properties
debug.game.video.support=true
debug.game.video.speed=true
```

The tested stock values before the manual change were:

- `debug.game.video.support=true`
- `debug.game.video.speed=false`

## Install

1. Download the generated module ZIP from GitHub Releases.
2. Open the SukiSU manager.
3. Open **Modules** and choose the local ZIP installation option.
4. Install the ZIP and reboot if the manager requests it.

**Do not flash this ZIP in TWRP or another custom Recovery.** It uses the KernelSU-style manager module format, not the Recovery installer format.

After boot, verify:

```sh
su
getprop debug.game.video.support
getprop debug.game.video.speed
```

Both should report `true`.

## Test

1. Force-stop Honor of Kings.
2. Launch it again.
3. Compare the TIMI splash / game entry sequence with the manual `setprop` test.

Package name commonly used by the mainland China build:

```sh
am force-stop com.tencent.tmgp.sgame
```

## Notes and limitations

- The feature is ROM-implementation-dependent. The two properties being present does not guarantee support on other Xiaomi devices or HyperOS builds.
- This module sets the properties at late-start boot. If a system service overwrites them later, a service hook may be needed; do not assume this simple module reproduces the HyperCeiler hook.
- No CPU frequency, GPU frequency, thermal limit, or scheduler settings are changed.
- Uninstall the module in the root manager and reboot to remove its boot-time behavior.
