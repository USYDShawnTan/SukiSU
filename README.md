# Xiaotan Modules

Personal Android root module laboratory.

A collection of small, independently maintained modules for Android devices, with a focus on Xiaomi / HyperOS experiments. The initial module targets HyperOS game splash-screen acceleration.

## Modules

| Module | Purpose | Status |
|---|---|---|
| [HyperOS Game Speed](modules/hyperos-game-speed/) | Enables the HyperOS game launch speed-up properties | Initial release / device-tested |

## Compatibility

The modules use the KernelSU-style module ZIP layout: `module.prop` and module files are placed at the ZIP root. They are intended for compatible root-manager module installers, including KernelSU-family managers such as SukiSU. Verify compatibility with the exact manager build.

**Install through the SukiSU manager's Modules page. Do not flash this ZIP from TWRP or another custom Recovery.** This is a manager-installable module archive, not a Recovery flashable package.

## Build

GitHub Actions packages each module directory into an installable ZIP when a version tag is pushed:

```bash
git tag hyperos-game-speed-v1.0.0
git push origin hyperos-game-speed-v1.0.0
```

The generated ZIP and SHA-256 checksum are attached to the GitHub Release. The archive contains `module.prop`, `system.prop`, and `service.sh` at its root.

## Safety

- Modules are designed to be systemless and should not modify the stock system partition.
- Always keep a copy of original property values and a recovery path.
- A property being set does not guarantee that every ROM build implements the associated feature.
- Test on the exact device / ROM / root manager combination before sharing or daily use.

## License

License: not yet selected. Check individual module directories for module-specific terms.
