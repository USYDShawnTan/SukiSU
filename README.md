# Xiaotan Modules

个人 Android Root 模块实验室，主要研究 Xiaomi / HyperOS 的小型、可独立维护模块。

## 模块列表

| 模块 | 功能 | 状态 |
|---|---|---|
| HyperOS Game Speed | 开启 HyperOS 游戏启动加速 / TIMI 三倍速 | Xiaomi 14 Ultra / HyperOS 4.0 手动验证 |
| Xiaotan Gaming Thermal | 仅关闭王者荣耀 Joyose 温度触发限帧 | 实验性，待目标设备验证 |

**模块用途、修改范围、安装验证、恢复方法与兼容性说明统一见 [MODULES.md](MODULES.md)。**

## 一键构建全部模块

只需使用一个 GitHub Actions 工作流：

[Build All Xiaotan Modules](https://github.com/USYDShawnTan/SukiSU/actions/workflows/build-all.yml)

选择 main 分支并输入一个统一版本号，例如 `1.0.1`。工作流会一次构建所有模块 ZIP、生成 SHA256，并发布到同一个 GitHub Release。

## 安装方式

所有 ZIP 使用 KernelSU 风格模块格式，通过 SukiSU → 模块 → 从本地安装。**不要通过 TWRP / Recovery 刷入。**

## 安全原则

- 保留原始配置和可恢复路径。
- 不将关闭游戏限帧等同于关闭硬件过热保护。
- 每个模块必须在目标设备、ROM 和 Root 管理器组合上实测。
- Gaming Thermal 基于 GPL-3.0 上游代码，详见模块目录。
