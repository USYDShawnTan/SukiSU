# Xiaotan Modules 模块目录

本仓库维护个人 Android Root 模块。所有安装包通过 SukiSU / 兼容 KernelSU 模块管理器安装，不是 TWRP Recovery 刷机包。

## 模块一览

| ZIP 文件 | 模块 | 作用 | 主要修改范围 | 适用范围 |
|---|---|---|---|---|
| `xiaotan-hyperos-game-speed-VERSION.zip` | HyperOS Game Speed | 开启 HyperOS 游戏启动三倍速 / TIMI 启动加速 | 设置 `debug.game.video.support` 与 `debug.game.video.speed` 为 true | 已在 Xiaomi 14 Ultra / HyperOS 4.0 手动验证；其他设备需自行验证 |
| `xiaotan-gaming-thermal-VERSION.zip` | Xiaotan Gaming Thermal | 关闭王者荣耀 Joyose 温度触发的游戏限帧策略 | 仅修改 Joyose 的王者荣耀 SGAME FPS 温控配置 | 目标 Xiaomi 14 Ultra（aurora）/ HyperOS 4.0；实验性 |

## 详细说明

### 1. HyperOS Game Speed

**解决什么问题**

开启 HyperOS 隐藏的游戏启动加速属性，缩短王者荣耀启动时的 TIMI 动画 / 进游戏阶段。

**修改内容**

```properties
debug.game.video.support=true
debug.game.video.speed=true
```

**不做什么**

- 不修改 CPU / GPU 频率。
- 不修改温控策略。
- 不需要 LSPosed 或 Zygisk。

**安装与验证**

通过 SukiSU → 模块 → 从本地安装 ZIP，按管理器提示重启。Root Shell 检查：

```sh
getprop debug.game.video.support
getprop debug.game.video.speed
```

预期均为 `true`。卸载模块并重启即可移除模块的开机属性设置；运行时属性可在重启后恢复原厂状态。

### 2. Xiaotan Gaming Thermal

**解决什么问题**

针对王者荣耀，关闭 Joyose 根据温度逐级降低游戏目标帧率的策略，减少 120 → 90 → 60 FPS 的温控限帧。

**修改内容**

- 复用 MiThermalScheduler v2.4.0 的 Joyose 配置读取、备份、变换、注入和恢复实现。
- 构建时将变换范围收窄到王者荣耀包名 `com.tencent.tmgp.sgame` 与 `SGAME` override。
- 不修改其他游戏的单独配置，也不修改全局 FPS 表。
- 游戏 CPU 上限保持官方策略。

**明确不修改**

- `mi_thermald` 系统温控配置。
- CPU / GPU / NPU 频率限制。
- 电池、充电、BCL、SoC 传感器和硬件过热保护。
- 显示热控刷新率策略。

这不代表手机在高温下有能力持续渲染 120 FPS；硬件自身仍可能因过热保护而降频。

**安装与验证**

通过 SukiSU → 模块 → 从本地安装 ZIP，重启后执行：

```sh
su
/data/adb/modules/xiaotan_gaming_thermal/bin/thermalctl joyose status
```

确认注入状态后，强制停止并重新启动王者荣耀：

```sh
am force-stop com.tencent.tmgp.sgame
```

观察实际 FPS、温度和稳定性。若未找到对应的 Joyose 配置，模块应中止修改并记录错误，不应尝试改写未知配置。

**恢复**

在模块仍启用时，执行：

```sh
su -c /data/adb/modules/xiaotan_gaming_thermal/bin/thermalctl joyose restore
```

随后在 SukiSU 中卸载模块。卸载脚本也会尝试恢复备份的官方 Joyose 配置。不要与完整 MiThermalScheduler 同时启用，因为双方会管理同一条 Joyose `booster_config` 数据库记录。

## 统一构建与发布

只需使用一个工作流：

[GitHub Actions — Build All Xiaotan Modules](https://github.com/USYDShawnTan/SukiSU/actions/workflows/build-all.yml)

步骤：

1. 点击 Run workflow。
2. Branch 选择 `main`。
3. 输入统一版本号，例如 `1.0.1`。
4. 点击 Run workflow。

工作流会：

- 构建两个模块。
- 分别生成独立 ZIP。
- 分别生成 SHA256 校验文件。
- 创建一个统一 GitHub Release：`Xiaotan Modules vVERSION`。
- 将全部 ZIP 与校验文件放入同一个 Release。

发布后从 [GitHub Releases](https://github.com/USYDShawnTan/SukiSU/releases) 下载所需模块。

## 兼容性与风险

- 模块使用 KernelSU 风格 ZIP 格式，通过 Root 管理器安装；不要在 TWRP / Recovery 中刷入。
- 模块兼容性取决于设备、ROM、Android 版本及 Root 管理器版本。
- Gaming Thermal 属于实验性数据库配置修改，必须先确认备份、注入和恢复均正常。
- 不要为了游戏帧率关闭电池或 SoC 硬件过热保护。
- 每次发布前应在目标设备实测，并记录 ROM build fingerprint 与 SukiSU 版本。

## 上游与许可证

Gaming Thermal 的 Joyose 引擎基于 MiChongs/MiThermalScheduler v2.4.0，遵循 GPL-3.0。详见模块目录中的 LICENSE 与 UPSTREAM.md。
