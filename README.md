# PeriBattery

PeriBattery 是一款专为 Windows 打造的无线外设电量管理工具。它常驻系统托盘，实时显示鼠标、键盘、耳机等无线设备的电量状态，并通过 Fluent 风格的中文面板与任务栏小组件，让剩余电量一眼可见。设备管理、刷新间隔、低电量提醒、开机自启等设置一应俱全，绿色便携、无需安装，让你告别外设突然没电的尴尬。

## 界面展示

<p align="center">
  <img src="panel.png" width="300" alt="Fluent 托盘面板">
  <img src="menu.png" width="300" alt="设备管理菜单">
</p>

<p align="center">
  <img src="widget.png" width="388" alt="任务栏电量小组件">
</p>

## 功能

- **全中文界面**：托盘菜单、面板、设备状态与低电量提醒均为中文显示。
- **Fluent 托盘面板**：设备总数与最低电量一目了然，可立即刷新、打开电量控制面板、管理设备；面板打开后点击桌面空白处自动收起。
- **任务栏电量小组件**：常驻任务栏，以图标、百分比和电量条呈现电量，充电、低电量、休眠/离线状态都有对应的视觉区分。
- **小组件样式**：悬浮光晕条、冰晶玻璃胶囊、环形电量徽章、极简竖柱电表、液态实体电池、5 段能量格栅六种样式，托盘菜单里一键切换。
- **设备管理**：查看每台设备的名称、连接方式、接收器与电量状态，可隐藏休眠或离线设备，保持列表清爽。
- **刷新与提醒**：刷新间隔 10 / 30 / 60 / 120 秒可选；低电量提醒阈值 10% / 15% / 20% / 25%，也可关闭。
- **开机自启**：随 Windows 登录启动，后台驻留托盘。
- **纯本地运行**：不联网、不上传设备信息、无遥测。

## 更新记录

### v1.0.1

界面

- 控制中心更名为 **PeriBattery · Bento Control Center**，设备页与设置页重新排布，在线/休眠设备分开计数。
- 新增 **小组件样式**：悬浮光晕条（默认）、冰晶玻璃胶囊、环形电量徽章、极简竖柱电表、液态实体电池、5 段能量格栅，托盘菜单直接切换。
- 新增状态提示：`正在扫描设备电量…`、`智能省电运行中`、`无线连接`。

性能与体验

- **智能省电**：锁屏/休眠时自动暂停轮询，解锁秒级唤醒。
- **零轮询缓存**：注册表变更事件驱动，消除 1 秒一次的无效查询。
- **渲染加速**：字体族全局缓存，移除悬停时的冗余重绘。
- **零点穿交互**：左键小组件全域直达面板，反应更快。
- **透明适配**：实时采样任务栏亮度，自适应深浅壁纸。
- **进程托管**：附属子进程随主程序退出自动回收。

安装包

- 安装包版本号同步为 1.0.1，安装内容、安装流程与卸载方式保持不变。

### v1.0.0

- 首个公开版本：托盘面板、任务栏电量小组件、设备管理、刷新间隔与低电量提醒、开机自启。

## 安装版（推荐）

提供两个安装包，安装流程相同，装入的是同一套 x64 程序：

| 安装包 | 适用系统 | 说明 |
| --- | --- | --- |
| `PeriBattery-Setup-v1.0.1-x64.exe` | Windows 10 / Windows 11（x64） | 标准安装，含开始菜单程序组与卸载项 |
| `PeriBattery-Setup-v1.0.1-arm64.exe` | Windows 11 on ARM（ARM64） | 同样的安装流程，面向 ARM64 设备 |

目前没有原生 ARM64 构建，ARM 设备上由系统内置的 x64 仿真运行。

安装程序会完成四件事：

1. 放入主程序 `PeriBattery.exe`、`headsetcontrol.exe` 与许可证文件。
2. 在开始菜单创建 `PeriBattery` 程序组（含卸载入口），桌面快捷方式可选。
3. 写入卸载项 `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\PeriBattery`，可在“设置 → 应用”里卸载。
4. 安装和卸载前自动结束正在运行的 `PeriBattery.exe`。

安装包未做代码签名。首次运行如遇 Windows SmartScreen，请选择“更多信息 → 仍要运行”。写入 Program Files 需要管理员权限。

静默安装与卸载（`/D=` 必须是最后一个参数，路径不加引号）：

```text
PeriBattery-Setup-v1.0.1-x64.exe /S /D=C:\Program Files\PeriBattery
"C:\Program Files\PeriBattery\uninstall.exe" /S
```

## 绿色便携版

免安装用法：

1. 下载本仓库的 `PeriBattery.exe` 和 `headsetcontrol.exe`。
2. 把两个文件放在同一个文件夹。
3. 双击 `PeriBattery.exe`。
4. 程序会驻留托盘；点击托盘图标打开面板，或点击任务栏小组件。

`headsetcontrol.exe` 用于补充识别部分耳机；缺少它时程序仍可运行，但耳机类设备支持会减少。

便携版不需要安装，也不需要 .NET 运行时。首次运行如遇 Windows SmartScreen，请选择“更多信息 → 仍要运行”（二进制未做代码签名）。

## 命令行

```text
PeriBattery.exe --list    # 列出设备与电量后退出
PeriBattery.exe --dump    # 输出 HID 集合与设备信息，便于排查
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
| `PeriBattery-Setup-v1.0.1-x64.exe` | 安装包，Windows 10 / 11 x64 |
| `PeriBattery-Setup-v1.0.1-arm64.exe` | 安装包，Windows 11 on ARM（ARM64） |
| `PeriBattery.exe` | 主程序 |
| `headsetcontrol.exe` | HeadsetControl 4.3.0，耳机电量补充读取 |
| `LICENSE.txt` | GNU GPL v3.0 |
| `THIRD_PARTY_NOTICES.txt` | 第三方组件与许可证说明 |
| `SHA256SUMS.txt` | 发布文件校验值 |
| `installer/PeriBattery.nsi` | 安装包脚本（NSIS 3.x，`ARCH=x64\|arm64`） |
| `installer/build-installer.ps1` | 一次编译两个架构的构建脚本 |
| `panel.png`、`menu.png`、`widget.png` | 界面展示图 |

## 校验值

```text
3C0FB5159C69E4ADCE0095210F5AA97148802E9DB17C1DB6677F323017A2822C  PeriBattery-Setup-v1.0.1-x64.exe
6E20CEA239DD9528241040D20886F4CE7EC989756A2C7E67907013EDEFA5D39D  PeriBattery-Setup-v1.0.1-arm64.exe
ECE8ADC5E54833963AA61726C8596CE05D9886F93B22B76CFAC093C0D3438D27  PeriBattery.exe
E371DA043710DDB8FC70AF77F2CCAD1CD03F8C6F49BA423E08764AD7A94A3C40  headsetcontrol.exe
861ADD93B3C86396A232624648869A75D16AB2A6A0326DED028CF18444F6FD57  PeriBattery-v1.0.1-portable.zip
```

## 兼容性

- Windows 10 / Windows 11，x64：原生运行
- Windows 11 on ARM（ARM64）：通过系统 x64 仿真运行，`-arm64` 与 `-x64` 安装包内容相同
- 任务栏小组件按主显示器任务栏定位，支持 100%–200% DPI
- 设置保存在 `HKCU\Software\PeriBattery`
- 不修改设备固件、不安装驱动、不写入外设

## 安装包构建

安装包使用 NSIS 3.x（Unicode、MUI2，简体中文 + 英文界面）构建，脚本位于 `installer/`：

```text
installer\PeriBattery.nsi   # 安装包脚本；-DARCH=x64 / -DARCH=arm64 决定产物
installer\build-installer.ps1      # 一次编译两个架构，输出到 installer\dist
```

```powershell
pwsh -File installer\build-installer.ps1 -Makensis 'C:\tools\nsis-3.11\makensis.exe'
```

安装包内的文件清单：`PeriBattery.exe`、`headsetcontrol.exe`、`LICENSE.txt`、`THIRD_PARTY_NOTICES.txt`、`uninstall.exe`。

## 许可证

本项目遵循 GNU General Public License v3.0，详见 `LICENSE.txt`。  
第三方组件许可见 `THIRD_PARTY_NOTICES.txt`。