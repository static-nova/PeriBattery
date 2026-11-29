# WirelessBattery-ZH

WirelessBattery-ZH 是一款 Windows 无线外设电量显示工具，常驻系统托盘，随时查看鼠标、键盘、耳机等无线设备的剩余电量。它提供全中文托盘菜单与 Fluent 风格面板，并可在任务栏显示电量小组件，百分比与电量条一目了然；支持设备管理、隐藏休眠/离线设备、自定义刷新间隔、低电量提醒与随 Windows 启动。提供安装版与绿色便携版两种用法。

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

## 安装版（推荐）

| 安装包 | 适用系统 | 说明 |
| --- | --- | --- |
| `WirelessBattery-ZH-Setup-v1.0.1-x64.exe` | Windows 10 / Windows 11（x64） | 安装到 `C:\Program Files\WirelessBattery-ZH` |
| `WirelessBattery-ZH-Setup-v1.0.1-arm64.exe` | Windows 11 on ARM（ARM64） | 同样的安装流程，面向 ARM64 设备 |

两个安装包安装的是同一套 x64 二进制：程序目前没有原生 ARM64 构建，在 Windows 11 on ARM 上由系统内置的 x64 仿真运行。

安装包会做这些事：

1. 安装主程序 `WirelessBattery-ZH.exe`、`headsetcontrol.exe`、许可证与第三方声明。
2. 在开始菜单创建 `Wireless Battery ZH` 程序组（含卸载入口），桌面快捷方式可选。
3. 写入卸载项 `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\WirelessBattery-ZH`，可在“设置 → 应用”里卸载。
4. 安装和卸载前自动结束正在运行的 `WirelessBattery-ZH.exe`。

安装包未做代码签名。首次运行如遇 Windows SmartScreen，请选择“更多信息 → 仍要运行”。写入 Program Files 需要管理员权限。

静默安装与卸载（`/D=` 必须是最后一个参数，路径不加引号）：

```text
WirelessBattery-ZH-Setup-v1.0.1-x64.exe /S /D=C:\Program Files\WirelessBattery-ZH
"C:\Program Files\WirelessBattery-ZH\uninstall.exe" /S
```

## 绿色便携版

1. 下载本仓库的 `WirelessBattery-ZH.exe` 和 `headsetcontrol.exe`。
2. 把两个文件放在同一个文件夹。
3. 双击 `WirelessBattery-ZH.exe`。
4. 程序会驻留托盘；点击托盘图标打开面板，或点击任务栏小组件。

`headsetcontrol.exe` 用于补充识别部分耳机；缺少它时程序仍可运行，但耳机类设备支持会减少。

便携版不需要安装，也不需要 .NET 运行时。首次运行如遇 Windows SmartScreen，请选择“更多信息 → 仍要运行”（二进制未做代码签名）。

## 命令行

```text
WirelessBattery-ZH.exe --list    # 列出设备与电量后退出
WirelessBattery-ZH.exe --dump    # 输出 HID 集合与设备信息，便于排查
```

## 支持设备

支持范围包括（取决于设备固件与连接方式）：

- ASUS ROG：Azoth、Pelta、Strix Scope II、Keris、Harpe、Gladius、Omni Receiver 等
- Razer：Viper、DeathAdder、BlackShark 等无线设备
- MCHOSE、ATK/VXE、G-Wolves、LAMZU、Keychron、AULA 等
- Logitech HID++、SteelSeries、Corsair、HyperX、Glorious、Cooler Master
- Xbox / DualSense / DualShock 手柄
- 标准 HID 电池、Windows 蓝牙电量
- HeadsetControl 支持的耳机

## 文件说明

| 文件 | 作用 |
| --- | --- |
| `WirelessBattery-ZH-Setup-v1.0.1-x64.exe` | 安装包，Windows 10 / 11 x64 |
| `WirelessBattery-ZH-Setup-v1.0.1-arm64.exe` | 安装包，Windows 11 on ARM（ARM64） |
| `WirelessBattery-ZH.exe` | 主程序 |
| `headsetcontrol.exe` | HeadsetControl 4.3.0，耳机电量补充读取 |
| `LICENSE.txt` | GNU GPL v3.0 |
| `THIRD_PARTY_NOTICES.txt` | 第三方组件与许可证说明 |
| `SHA256SUMS.txt` | 发布文件校验值 |
| `installer/WirelessBattery-ZH.nsi` | 安装包脚本（NSIS 3.x，`ARCH=x64\|arm64`） |
| `installer/build-installer.ps1` | 一次编译两个架构的构建脚本 |
| `panel.png`、`menu.png`、`widget.png` | 界面展示图 |

## 校验值

```text
E9B492D2F1F42F8E588F32770DE85FE4E429FF34EB0912417AF34A36D8F52047  WirelessBattery-ZH-Setup-v1.0.1-x64.exe
862EC8ED4320C9A3AF8AA58661814F8351461C0CAC834BB712100CDF4CFACFDD  WirelessBattery-ZH-Setup-v1.0.1-arm64.exe
5BAD67DA3F64714C42821494B504215D0F98730CBDD3A80F5D1EA14998E96116  WirelessBattery-ZH.exe
E371DA043710DDB8FC70AF77F2CCAD1CD03F8C6F49BA423E08764AD7A94A3C40  headsetcontrol.exe
```

## 兼容性

- Windows 10 / Windows 11，x64：原生运行
- Windows 11 on ARM（ARM64）：通过系统 x64 仿真运行，`-arm64` 与 `-x64` 安装包内容相同
- 任务栏小组件按主显示器任务栏定位，支持 100%–200% DPI
- 设置保存在 `HKCU\Software\WirelessBattery`
- 不修改设备固件、不安装驱动、不写入外设

## 安装包构建

安装包使用 NSIS 3.x（Unicode、MUI2，简体中文 + 英文界面）构建，脚本位于 `installer/`：

```text
installer\WirelessBattery-ZH.nsi   # 安装包脚本；-DARCH=x64 / -DARCH=arm64 决定产物
installer\build-installer.ps1      # 一次编译两个架构，输出到 installer\dist
```

```powershell
pwsh -File installer\build-installer.ps1 -Makensis 'C:\tools\nsis-3.11\makensis.exe'
```

安装包内的文件清单：`WirelessBattery-ZH.exe`、`headsetcontrol.exe`、`LICENSE.txt`、`THIRD_PARTY_NOTICES.txt`、`uninstall.exe`。

## 许可证

本项目遵循 GNU General Public License v3.0，详见 `LICENSE.txt`。  
第三方组件许可见 `THIRD_PARTY_NOTICES.txt`。

