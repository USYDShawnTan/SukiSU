# Xiaotan Modules

Personal Android root module laboratory.

A collection of small, independently maintained modules for Android devices, with a focus on Xiaomi / HyperOS experiments. The initial module targets HyperOS game splash-screen acceleration.

## Modules

| Module | Purpose | Status |
|---|---|---|
| [HyperOS Game Speed](modules/hyperos-game-speed/) | Enables the HyperOS game launch speed-up properties | Initial release / device-tested |

## Compatibility

The modules are designed around the common Magisk module ZIP layout. They are intended for Magisk and KernelSU-family managers such as SukiSU when the manager supports standard Magisk-compatible modules. Compatibility is not assumed merely from the manager name: test each module on the target device and manager version.

## Build

GitHub Actions packages each module directory into an installable ZIP when a version tag is pushed:

```bash
git tag hyperos-game-speed-v1.0.0
git push origin hyperos-game-speed-v1.0.0
```

The generated ZIP is attached to the GitHub Release.

## Safety

- Modules are systemless and should not modify the stock system partition.
- Always keep a copy of the original property values and a recovery path.
- A property being set does not guarantee that every ROM build implements the associated feature.
- Test on the exact device / ROM / root manager combination before sharing or daily use.

## License

Unless a module directory contains its own license, the repository contents are provided under the MIT License.
