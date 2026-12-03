# Xiaotan Modules

Personal Android root module laboratory.

A collection of small, independently maintained modules for Android devices, with a focus on Xiaomi / HyperOS experiments.

## Modules

| Module | Purpose | Status |
|---|---|---|
| [HyperOS Game Speed](modules/hyperos-game-speed/) | Enables HyperOS game splash-screen speed-up properties | Manually tested on Xiaomi 14 Ultra / HyperOS 4.0 |
| [Xiaotan Gaming Thermal](modules/xiaotan-gaming-thermal/) | Disables Joyose temperature-based game FPS throttling only | Experimental; target Xiaomi 14 Ultra / HyperOS 4.0 |

## Compatibility

The modules use a KernelSU-style module ZIP layout and are intended for compatible root-manager module installers, including SukiSU. Verify compatibility with the exact manager build.

**Install through the SukiSU manager's Modules page. Do not flash these ZIPs from TWRP or another custom Recovery.**

## Build

Each module has a dedicated GitHub Actions workflow. Push a matching version tag or manually run the workflow:

- Game Speed: `hyperos-game-speed-v1.0.0`
- Gaming Thermal: `xiaotan-gaming-thermal-v1.0.0`

The generated manager-installable ZIP and SHA-256 checksum are attached to the GitHub Release.

## Safety

- Modules are designed to be systemless and should not modify the stock system partition.
- Keep a recovery path and preserve original configuration backups.
- Test on the exact device / ROM / root-manager combination before daily use.
- Gaming Thermal only modifies Joyose's game FPS temperature policy; it does not remove hardware thermal protection.

## Licensing

See each module directory for its license and upstream provenance. The Gaming Thermal module includes GPL-3.0-derived upstream components.
