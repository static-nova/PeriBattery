# PeriBattery

<p align="left">
  <a href="https://github.com/static-nova/PeriBattery/releases/latest"><img src="https://img.shields.io/github/v/release/static-nova/PeriBattery?label=Release&color=2563eb" alt="Latest Release"></a>
  <img src="https://img.shields.io/badge/Platform-Windows%2010%20%2F%2011%20x64-0ea5e9" alt="Platform">
  <a href="LICENSE.txt"><img src="https://img.shields.io/badge/License-GPL--3.0-16a34a" alt="License GPL-3.0"></a>
</p>

PeriBattery 是一款专为 Windows 10 / 11 打造的轻量级无线外设电量管理工具，专注监测无线**鼠标、键盘与耳机 / TWS**（自动过滤游戏手柄与蓝牙音箱）。程序原生构建、无需 .NET 运行时，常驻系统托盘并通过 Fluent 风格全中文面板与任务栏小组件，实时呈现 2.4G 接收器、蓝牙 / BLE 等多协议设备的剩余电量、连接状态与预计续航；支持 9 种任务栏组件样式、双分栏偏好设置、基于电压与放电采样的贝叶斯续航估算、防抖与分体通道低电量提醒，以及带 SHA-256 校验的安全在线更新。

## 界面展示

<p align="center">
  <img src="panel.png" width="480" alt="主面板：活跃供电与休眠与待机分组、协议标签与预计续航">
</p>

<p align="center">
  <img src="settings.png" width="360" alt="偏好设置（外观与任务栏）：实时预览、9 种任务栏组件样式与界面主题">
  &nbsp;&nbsp;
  <img src="settings-monitor.png" width="380" alt="偏好设置（监测与系统）：轮询间隔、低电量提醒阈值、开机自启与 v1.1.7 在线更新">
</p>

<p align="center">
  <img src="widget.png" width="388" alt="任务栏电量小组件：多设备电量图标与百分比">
</p>

## 核心功能

- **Fluent 中文主面板与设备详情**：按「活跃供电 / 休眠与待机」分组显示设备名称、协议标签（`2.4G` / `OMNI` / `BT` 等）、电量百分比、休眠状态与预计续航；支持设备排序、置顶优先及单个设备在任务栏的隐藏/恢复；点击设备卡片可展开查看耗电速度、电池电压、已统计时长、累计掉电与置信度。
- **任务栏多设备小组件（9 种样式）**：常驻任务栏以图标、电量条与百分比并列展示外设电量，内置「光晕、胶囊、圆环、竖柱、电池、格栅、纯数、仪表、点阵」9 种样式；支持「透明任务栏自适应背板」与「任务栏隐藏休眠设备」，不占用多余宽度。
- **双分栏偏好设置与实时预览**：偏好设置分为「外观与任务栏」「监测与系统」两栏。外观栏提供「深色 / 浅色 / 透明」三档实时预览底色、3×3 可视化样式网格与「跟随系统 / 深色 / 浅色」主题切换；监测与系统栏集中管理轮询间隔、低电量提醒、开机自启与在线更新。
- **贝叶斯续航估算与先验持久化**：融合实际放电采样与 2.4G HID 读取到的电池毫伏电压推算剩余可用时长，按采样成熟度区分置信等级，充电或休眠时自动暂停统计避免污染模型；估算先验参数持久化保存至 `HKCU\Software\PeriBattery\EtaPriors`，重启后无需从零重新学习。
- **多协议 HID 探测与五道安全护栏**：支持多种主流 2.4G 主控主动查电与蓝牙 BLE 多电池聚合，同 VID 按报告长度与 `UsagePage` 精确分流；内置五道安全护栏——严禁向标准键鼠输入接口（`UsagePage == 0x0001`）发包、共享短句柄避免抢占官方软件与网页驱动、失败与休眠冷却退避（热插拔/解锁/唤醒时软重置并保留缓存）、用户操作触发休眠槽位快速唤醒，以及统一过滤游戏手柄与蓝牙音箱。
- **防抖低电量提醒与分体通道支持**：后台轮询间隔可选 `10 秒 / 30 秒 / 60 秒 / 2 分钟`，低电量提醒阈值可选 `10% / 15% / 20% / 25%` 或关闭；采用连续 2 次低于阈值触发的防抖状态机，支持 TWS 左/右耳与分体键盘主/副独立通道提醒，充电或电量回升后自动重置。
- **安全在线更新**：对接 GitHub Releases 检查与升级（支持 24 小时静默节流），强制 HTTPS 且禁止降级重定向，启用 `Content-Length` 与 Fail-Closed `SHA256` 校验，并支持替换失败自动回滚到原版本。
- **纯本地运行**：无遥测、不上传任何设备或系统信息（仅在检查/下载更新时访问 GitHub Releases）。

## 支持设备

聚焦无线**鼠标、键盘与耳机 / TWS**（具体支持与可读字段取决于设备固件与连接方式）：

- **主流外设与私有 2.4G 协议**
  - **ASUS ROG**：Azoth、Pelta、Strix Scope II、Keris、Harpe、Gladius、Chakram、Spatha、Omni Receiver 等
  - **Razer**：Viper、DeathAdder、Basilisk、BlackShark、Barracuda 等无线设备
  - **Logitech / SteelSeries / Corsair / HyperX / Glorious / Cooler Master**：Logitech HID++、SteelSeries Arctis、Corsair、HyperX Cloud、Glorious 等
- **2.4G 主控方案与客制化键鼠协议**
  - **Compx 17B**：迈从 MCHOSE、VGN / ATK / VXE、Pulsar、Darmoshark、Attack Shark、Endgame Gear、Finalmouse、黑爵 Ajazz、狼蛛 AULA、Zaopin、Waizowl、Incott、Scyrox 等
  - **Nordic 64B**：Lamzu、WLMouse
  - **雷柏 Rapoo**：双轨读取与 5 分钟被动保活缓存
  - **BenQ Zowie**：主动查电与电池电压解析
  - **QMK 无线键盘**：Keychron、Lemokey、NuPhy、MonsGeek、Akko、Royal Kludge 等
- **无线耳机与 TWS**
  - **Sony INZONE**、**漫步者 HECATE**、**Airoha 方案 TWS**（支持左/右耳与充电仓电量）
  - **水月雨 Moondrop**、**Turtle Beach**、**EPOS** 以及内置 HeadsetControl 支持的耳机
- **通用标准协议**
  - 标准 HID 电池（`UsagePage 0x0084` / Windows PnP 电池）
  - Windows 蓝牙与 BLE GATT Battery Service（`0x180F`，支持 TWS / 分体键盘多电池聚合）

## 安装与卸载

### 安装步骤

1. **下载安装包**：从 [Releases](https://github.com/static-nova/PeriBattery/releases/latest) 下载 `PeriBattery_Setup_v1.1.7.exe`（Windows 10 / 11 x64，本版仅以安装包形式分发）。
2. **运行向导**：双击运行。安装包与主程序均未做代码签名，首次运行如遇 Windows SmartScreen 提示，请选择「更多信息 → 仍要运行」。
3. **完成安装**：采用**当前用户权限安装**（默认无需 UAC 提权，支持自定义安装目录，减少后续在线更新的权限冲突）。安装前会自动向运行中的实例发送 `WM_CLOSE` 优雅退出，完成后创建开始菜单快捷方式与系统卸载项。

如需核验文件完整性，可对照仓库中的 [`SHA256SUMS.txt`](SHA256SUMS.txt) 校验安装包与安装后的主程序 `PeriBattery_v1.1.7.exe`。

### 卸载

在「设置 → 应用」中找到 PeriBattery 卸载，或运行安装目录下的 `unins000.exe`。卸载前会自动关闭运行中的程序，并同步清理开机自启项、注册表配置（`HKCU\Software\PeriBattery`）及临时诊断日志。

### 静默安装与卸载（高级）

静默升级会自动保持升级前的运行状态；省略 `/DIR` 时将安装到默认用户目录：

```text
PeriBattery_Setup_v1.1.7.exe /VERYSILENT /SUPPRESSMSGBOXES /NORESTART /DIR="D:\PeriBattery"
unins000.exe /VERYSILENT
```

## 命令行与诊断排查

在安装目录下运行主程序 `PeriBattery_v1.1.7.exe`：

```text
PeriBattery_v1.1.7.exe --list    # 列出已识别的外设与电量后退出（同步保存至 %TEMP%\PeriBattery-list.txt）
PeriBattery_v1.1.7.exe --dump    # 输出 HID 描述符、协议匹配、退避状态与厂商接口原始应答（同步保存至 %TEMP%\PeriBattery-dump.txt）
```

- **主动查电开关**：如需排查特定外设兼容问题，可通过注册表 `HKCU\Software\PeriBattery\ActiveHidProbe`（`REG_DWORD`，`1` 开启 / `0` 关闭，默认 `1`）控制 2.4G 主动查电探测。

## v1.1.7 更新亮点

- **外设协议大幅扩充**：新增 Compx 17B、Nordic 64B、雷柏 Rapoo、BenQ Zowie、QMK 键盘、Airoha TWS、Sony INZONE 与漫步者 HECATE 协议支持，加入同 VID 按报告长度与 `UsagePage` 分流、五道安全护栏、BLE 多电池聚合及非目标设备过滤，并增强 `--dump` HID 诊断输出。
- **提醒与续航升级**：重构低电量防抖提醒状态机并支持 TWS / 分体键盘独立通道提醒；将 2.4G HID 毫伏电压接入贝叶斯续航估算引擎，配合先验持久化进一步提升估算精度与稳态表现。
- **安装与更新加固**：在线更新强化 HTTPS 与 Fail-Closed SHA-256 校验、细分错误提示及失败自动回滚；安装包升级为当前用户权限安装、`WM_CLOSE` 优雅退出与卸载全量清理。

完整历史版本更新记录请查看 [GitHub Releases](https://github.com/static-nova/PeriBattery/releases)。

## 许可证

本项目遵循 GNU General Public License v3.0，详见 [`LICENSE.txt`](LICENSE.txt)。  
第三方组件许可见 [`THIRD_PARTY_NOTICES.txt`](THIRD_PARTY_NOTICES.txt)。
