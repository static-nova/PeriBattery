# PeriBattery

PeriBattery 是一款专为 Windows 打造的无线外设电量管理工具。它常驻系统托盘，实时显示鼠标、键盘、耳机等无线设备的剩余电量与连接方式，通过 Fluent 风格的中文面板与任务栏小组件，让电量状态一眼可见。面板按「活跃供电 / 休眠与待机」分组呈现设备，详情页可查看耗电速度、电压与采样置信度，并依据实际放电采样估算预计续航；偏好设置中可切换任务栏样式与界面主题、开启透明自适应背板、调整轮询间隔与低电量提醒阈值，并支持随 Windows 登录自启与 GitHub 在线更新。

## 界面展示

<p align="center">
  <img src="panel.png" width="440" alt="设备面板：活跃供电与休眠设备分组，电量与采样状态">
</p>

<p align="center">
  <img src="settings.png" width="380" alt="偏好设置：任务栏样式、界面主题、轮询间隔与低电量提醒">
</p>

<p align="center">
  <img src="widget.png" width="420" alt="任务栏电量小组件：多设备电量百分比">
</p>

## 功能

- **全中文界面**：托盘菜单、面板、设备状态与低电量提醒均为中文。
- **设备面板**：按「活跃供电 / 休眠与待机」分组，显示设备名、连接方式（2.4G / OMNI 接收器）、电量百分比与状态（采样中 / 休眠中），点击卡片查看详情。
- **任务栏小组件**：图标 + 电量条 + 百分比，多设备并列显示；可设置是否在任务栏隐藏休眠设备。
- **任务栏样式**：光晕、胶囊、电池、圆环、竖柱、格栅、纯数、仪表、点阵等多种样式，菜单里一键切换。
- **界面主题**：跟随系统 / 深色 / 浅色三档，支持透明任务栏自适应背板，配合「实时预览」直接对照效果。
- **监测与提醒**：后台轮询间隔 10 / 30 / 60 秒、2 分钟可选；低电量提醒阈值 10% / 15% / 20% / 25%，也可关闭。
- **开机自启**：随 Windows 登录启动，静默驻留托盘。
- **在线更新**：检查 GitHub Releases，已是最新版时提示「已是 GitHub 最新版本」，发现新版可下载、校验并替换重启。
- **纯本地运行**：不联网上传设备信息，无遥测。

## 安装说明与教程

### 安装步骤

1. **下载**：从 [Releases](https://github.com/static-nova/PeriBattery/releases) 下载 `PeriBattery_Setup_v1.1.5.exe`（Windows 10 / 11 x64）。
2. **运行安装包**：双击运行；安装包未做代码签名，如遇 SmartScreen 请选择「更多信息 → 仍要运行」。
3. **完成安装**：安装到 Program Files，创建开始菜单与卸载项，安装前会自动结束正在运行的 `PeriBattery.exe`。

### 卸载

在「设置 → 应用」中找到 PeriBattery 卸载，或运行安装目录下的 `unins000.exe`。

### 静默安装与卸载（高级）

```text
PeriBattery_Setup_v1.1.5.exe /VERYSILENT /SUPPRESSMSGBOXES /NORESTART /DIR="C:\Program Files\PeriBattery"
unins000.exe /VERYSILENT
```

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
- 黑爵、狼蛛、雷柏、迈从、漫步者、水月雨、蜻蜓 等国产外设品牌
- Xbox / DualSense / DualShock 手柄
- 标准 HID 电池、Windows 蓝牙电量

## 许可证

本项目遵循 GNU General Public License v3.0，详见 `LICENSE.txt`。  
第三方组件许可见 `THIRD_PARTY_NOTICES.txt`。
