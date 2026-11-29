<#
.SYNOPSIS
  构建 Wireless Battery ZH 的两个安装包（x64 / arm64）。

.DESCRIPTION
  使用 NSIS 3.x 编译 installer\WirelessBattery-ZH.nsi，输出到 installer\dist。
  载荷取自仓库根目录：WirelessBattery_zh.exe（安装时改名 WirelessBattery-ZH.exe）、
  headsetcontrol.exe、LICENSE.txt、THIRD_PARTY_NOTICES.txt。

.EXAMPLE
  pwsh -File installer\build-installer.ps1
  pwsh -File installer\build-installer.ps1 -Makensis 'C:\tools\nsis\makensis.exe'
#>
[CmdletBinding()]
param(
    [string]$Makensis,
    [string]$StageDir,
    [string]$Version = '1.0.1',
    [string[]]$Arch = @('x64', 'arm64'),
    [switch]$SkipHash
)

$ErrorActionPreference = 'Stop'

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot  = Split-Path -Parent $scriptDir
$outDir    = Join-Path $scriptDir 'dist'

# makensis 在某些受限环境里无法直接写入仓库路径（含中文或受沙箱限制），
# 因此先在 StageDir 里产出，再复制回 dist。默认用临时目录，可用 -StageDir 覆盖。
$stageOut  = if ($StageDir) { $StageDir } else { Join-Path ([System.IO.Path]::GetTempPath()) 'wbzh-installer' }

function Resolve-Makensis {
    param([string]$Explicit)

    $candidates = @()
    if ($Explicit) { $candidates += $Explicit }
    if ($env:NSIS_DIR) { $candidates += (Join-Path $env:NSIS_DIR 'makensis.exe') }
    $candidates += @(
        'C:\Users\Administrator\Documents\deepseek-harness\default-workspace\wedgu-build\tools\nsis-3.11\nsis-3.11\makensis.exe',
        'C:\Program Files (x86)\NSIS\makensis.exe',
        'C:\Program Files\NSIS\makensis.exe'
    )
    foreach ($c in $candidates) {
        if ($c -and (Test-Path -LiteralPath $c)) { return (Resolve-Path -LiteralPath $c).Path }
    }
    $cmd = Get-Command makensis.exe -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    throw '找不到 makensis.exe：请用 -Makensis 指定路径，或解压 NSIS 3.x 后设置 NSIS_DIR。'
}

$makensis = Resolve-Makensis -Explicit $Makensis
Write-Host "makensis = $makensis"
& $makensis /VERSION
Write-Host "version  = $Version"

New-Item -ItemType Directory -Force -Path $outDir, $stageOut | Out-Null

$payload = @(
    (Join-Path $repoRoot 'WirelessBattery_zh.exe'),
    (Join-Path $repoRoot 'headsetcontrol.exe'),
    (Join-Path $repoRoot 'LICENSE.txt'),
    (Join-Path $repoRoot 'THIRD_PARTY_NOTICES.txt')
)
foreach ($f in $payload) {
    if (-not (Test-Path -LiteralPath $f)) { throw "缺少载荷文件：$f" }
}

$nsi = Join-Path $scriptDir 'WirelessBattery-ZH.nsi'
$built = @()

foreach ($a in $Arch) {
    Write-Host "`n=== 编译 $a ==="
    $defineArch = "-DARCH=$a"
    $defineVer  = "-DVERSION=$Version"
    $defineOut  = "-DOUTDIR=$stageOut"
    & $makensis -INPUTCHARSET UTF8 $defineArch $defineVer $defineOut $nsi
    if ($LASTEXITCODE -ne 0) { throw "makensis 失败（$a，exit=$LASTEXITCODE）" }

    $name   = "WirelessBattery-ZH-Setup-v$Version-$a.exe"
    $staged = Join-Path $stageOut $name
    if (-not (Test-Path -LiteralPath $staged)) { throw "未生成安装包：$staged" }

    $target = Join-Path $outDir $name
    Copy-Item -LiteralPath $staged -Destination $target -Force
    $built += Get-Item -LiteralPath $target
}

Write-Host "`n=== 产物 ==="
foreach ($f in $built) {
    $size = '{0:N0}' -f $f.Length
    Write-Host ("{0,-46} {1,12} bytes" -f $f.Name, $size)
}

if (-not $SkipHash) {
    Write-Host "`n=== SHA256 ==="
    foreach ($f in $built) {
        $h = (Get-FileHash -LiteralPath $f.FullName -Algorithm SHA256).Hash
        Write-Host ("{0}  {1}" -f $h, $f.Name)
    }
}


