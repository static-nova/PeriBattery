# WirelessBattery-ZH

WirelessBattery-ZH 是一款 Windows 无线外设电量显示工具，常驻系统托盘，随时查看鼠标、键盘、耳机等无线设备的剩余电量。它提供全中文托盘菜单与 Fluent 风格面板，并可在任务栏显示电量小组件，百分比与电量条一目了然；支持设备管理、隐藏休眠/离线设备、自定义刷新间隔、低电量提醒与随 Windows 启动，轻量免安装，解压即可使用。

保留原程序的外设电量读取、托盘图标、低电量提醒和开机启动逻辑；重做了中文托盘菜单与 Fluent 风格面板，并为 Windows 11 任务栏增加设备电量小组件。

> 本项目是非官方个人构建，不是上游作者发布的版本。

## 界面展示

<p align="center">
  <img src="panel.png" width="300" alt="Fluent 托盘面板">
  <img src="menu.png" width="300" alt="设备管理菜单">
</p>

<p align="center">
  <img src="widget.png" width="388" alt="任务栏电量小组件">
</p>

## 功能

- **中文界面**：托盘菜单、设备状态、设置项、低电量提醒全部中文化。
- **Fluent 托盘面板**：设备数量与最低电量摘要、打开电量控制面板、立即刷新、设备管理、任务栏小组件、隐藏休眠/离线设备、刷新间隔、低电量提醒、随 Windows 启动、退出。
- **任务栏电量小组件**：设备图标、百分比、电量进度条、充电闪电、低电量配色、休眠/离线淡化显示。
- **点击桌面关闭**：面板打开后，点击桌面空白处会自动收起，不需要再点一次托盘图标。
- **设备管理**：查看设备名称、连接方式、接收器和电量状态；可隐藏休眠或离线设备。
- **刷新间隔**：10 秒 / 30 秒 / 60 秒 / 120 秒。
- **低电量提醒**：10% / 15% / 20% / 25% / 关闭。
- **开机启动**：随 Windows 登录启动，后台驻留托盘。
- **本地运行**：不联网、不上传设备信息、不包含遥测。

## 快速开始

1. 下载本仓库的 `WirelessBattery-ZH.exe` 和 `headsetcontrol.exe`。
2. 把两个文件放在同一个文件夹。
3. 双击 `WirelessBattery-ZH.exe`。
4. 程序会驻留托盘；点击托盘图标打开面板，或点击任务栏小组件。

`headsetcontrol.exe` 用于补充识别部分耳机；缺少它时程序仍可运行，但耳机类设备支持会减少。

程序是绿色便携版，不需要安装，也不需要 .NET 运行时。首次运行如遇 Windows SmartScreen，请选择“更多信息 → 仍要运行”（二进制未做代码签名）。

## 命令行

```text
WirelessBattery-ZH.exe --list    # 列出设备与电量后退出
WirelessBattery-ZH.exe --dump    # 输出 HID 集合与设备信息，便于排查
```

## 支持设备

设备协议与识别逻辑来自上游项目，支持范围包括（取决于设备固件与连接方式）：

- ASUS ROG：Azoth、Pelta、Strix Scope II、Keris、Harpe、Gladius、Omni Receiver 等
- Razer：Viper、DeathAdder、BlackShark 等无线设备
- MCHOSE、ATK/VXE、G-Wolves、LAMZU、Keychron、AULA 等
- Logitech HID++、SteelSeries、Corsair、HyperX、Glorious、Cooler Master
- Xbox / DualSense / DualShock 手柄
- 标准 HID 电池、Windows 蓝牙电量
- HeadsetControl 支持的耳机

具体协议、限制和未支持型号请参考上游文档：

- [artnway/WirelessBatteryRings](https://github.com/artnway/WirelessBatteryRings)
- [HeadsetControl](https://github.com/Sapd/HeadsetControl)

## 文件说明

| 文件 | 作用 |
| --- | --- |
| `WirelessBattery-ZH.exe` | 主程序 |
| `headsetcontrol.exe` | HeadsetControl 4.3.0，耳机电量补充读取 |
| `LICENSE.txt` | GNU GPL v3.0 |
| `THIRD_PARTY_NOTICES.txt` | 第三方组件与许可证说明 |
| `SHA256SUMS.txt` | 发布文件校验值 |
| `panel.png`、`menu.png`、`widget.png` | 界面展示图 |

## 校验值

```text
6CE6854F1B2F20D8ADC24D76DA1CEAA262B73BB46893EC4A046478D84A12CCE9  WirelessBattery-ZH.exe
E371DA043710DDB8FC70AF77F2CCAD1CD03F8C6F49BA423E08764AD7A94A3C40  headsetcontrol.exe
```

## 兼容性

- Windows 10 / Windows 11，x64
- 任务栏小组件按主显示器任务栏定位，支持 100%–200% DPI
- 设置保存在 `HKCU\Software\WirelessBattery`
- 不修改设备固件、不安装驱动、不写入外设

## 构建与来源

本仓库主要提供可运行的便携二进制。界面显示逻辑在原生程序中完成，包含中文本地化、Fluent 自绘菜单、任务栏小组件和点击桌面关闭补丁。

上游项目与许可证：

- **Wireless Battery / WirelessBatteryRings**：GPL-3.0-or-later  
  <https://github.com/artnway/WirelessBatteryRings>
- **原始 Wireless Battery v1.0.4**：作者 krisgfx9 及贡献者  
  上游镜像：<https://github.com/notjiccu/wireless-device-battery-monitor/tree/v1.0.4>
- **HeadsetControl 4.3.0**：GPL-3.0  
  <https://github.com/Sapd/HeadsetControl/releases/tag/4.3.0>

如需对应源代码或复现构建，请优先参考上述上游仓库的 `src/`、`Makefile` 与发布说明。

## 许可证

本项目遵循 GNU General Public License v3.0，详见 `LICENSE.txt`。  
第三方组件许可见 `THIRD_PARTY_NOTICES.txt`。

