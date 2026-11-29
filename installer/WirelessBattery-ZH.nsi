; =====================================================================
;  WirelessBattery-ZH installer  (NSIS 3.x / MUI2)
;  Build:  makensis -DARCH=x64    WirelessBattery-ZH.nsi
;          makensis -DARCH=arm64  WirelessBattery-ZH.nsi
; =====================================================================

Unicode true

!include "MUI2.nsh"
!include "LogicLib.nsh"
!include "x64.nsh"
!include "FileFunc.nsh"
!include "WinVer.nsh"

; ---------------------------------------------------------------- params
!ifndef ARCH
  !define ARCH "x64"
!endif
!ifndef VERSION
  !define VERSION "1.0.1"
!endif
!ifndef SRCDIR
  !define SRCDIR "${__FILEDIR__}\.."
!endif
!ifndef OUTDIR
  !define OUTDIR "${__FILEDIR__}\dist"
!endif
!ifndef ICONFILE
  !define ICONFILE "${__FILEDIR__}\app.ico"
!endif

!if "${ARCH}" == "arm64"
  !define ARCH_FILE_TAG "arm64"
  !define ARCH_LABEL    "ARM64"
  !define ARCH_BUILDDESC "ARM64 · Windows 11 on ARM"
!else
  !define ARCH_FILE_TAG "x64"
  !define ARCH_LABEL    "x64"
  !define ARCH_BUILDDESC "x64 · Windows 10/11 64 位"
!endif

!define PRODUCT_NAME      "Wireless Battery ZH"
!define PRODUCT_SHORT     "Wireless Battery ZH"
!define PRODUCT_EXE       "WirelessBattery-ZH.exe"
!define PRODUCT_PUBLISHER "static-nova"
!define PRODUCT_URL       "https://github.com/static-nova/WirelessBattery-ZH"
!define UNINST_KEY        "Software\Microsoft\Windows\CurrentVersion\Uninstall\WirelessBattery-ZH"
!define UNINST_EXE        "uninstall.exe"

Name "${PRODUCT_NAME} ${VERSION} (${ARCH_LABEL})"
OutFile "${OUTDIR}\WirelessBattery-ZH-Setup-v${VERSION}-${ARCH_FILE_TAG}.exe"
InstallDir "$PROGRAMFILES64\WirelessBattery-ZH"
InstallDirRegKey HKLM "${UNINST_KEY}" "InstallLocation"
RequestExecutionLevel admin
SetCompressor /SOLID lzma
SetCompressorDictSize 32
BrandingText "${PRODUCT_NAME} v${VERSION} · ${ARCH_LABEL} · ${PRODUCT_PUBLISHER}"

VIProductVersion "${VERSION}.0"
VIAddVersionKey /LANG=2052 "ProductName"     "${PRODUCT_NAME}"
VIAddVersionKey /LANG=2052 "FileDescription" "${PRODUCT_NAME} ${VERSION} 安装程序（${ARCH_BUILDDESC}）"
VIAddVersionKey /LANG=2052 "FileVersion"     "${VERSION}.0"
VIAddVersionKey /LANG=2052 "ProductVersion"  "${VERSION}"
VIAddVersionKey /LANG=2052 "CompanyName"     "${PRODUCT_PUBLISHER}"
VIAddVersionKey /LANG=2052 "LegalCopyright"  "GNU GPL v3.0 · ${PRODUCT_PUBLISHER}"
VIAddVersionKey /LANG=1033 "ProductName"     "${PRODUCT_NAME}"
VIAddVersionKey /LANG=1033 "FileDescription" "${PRODUCT_NAME} ${VERSION} Setup (${ARCH_LABEL})"
VIAddVersionKey /LANG=1033 "FileVersion"     "${VERSION}.0"
VIAddVersionKey /LANG=1033 "CompanyName"     "${PRODUCT_PUBLISHER}"
VIAddVersionKey /LANG=1033 "LegalCopyright"  "GNU GPL v3.0 · ${PRODUCT_PUBLISHER}"

ManifestSupportedOS all
ManifestDPIAware true

; ------------------------------------------------------------- interface
!define MUI_ABORTWARNING
!if /FileExists "${ICONFILE}"
  !define MUI_ICON   "${ICONFILE}"
  !define MUI_UNICON "${ICONFILE}"
!endif

!define MUI_WELCOMEPAGE_TITLE "$(WEL_TITLE)"
!define MUI_WELCOMEPAGE_TEXT  "$(WEL_TEXT)"
!define MUI_LICENSEPAGE_CHECKBOX
!define MUI_LICENSEPAGE_CHECKBOX_TEXT "$(LIC_ACCEPT)"
!define MUI_DIRECTORYPAGE_TEXT_TOP "$(DIR_TEXT)"
!define MUI_FINISHPAGE_RUN "$INSTDIR\${PRODUCT_EXE}"
!define MUI_FINISHPAGE_RUN_TEXT "$(FIN_RUN)"
!define MUI_FINISHPAGE_LINK "$(FIN_LINK)"
!define MUI_FINISHPAGE_LINK_LOCATION "${PRODUCT_URL}"
!define MUI_FINISHPAGE_NOREBOOTSUPPORT

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_LICENSE "${SRCDIR}\LICENSE.txt"
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_COMPONENTS
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_UNPAGE_FINISH

!insertmacro MUI_LANGUAGE "SimpChinese"
!insertmacro MUI_LANGUAGE "English"

; ----------------------------------------------------------------- texts
LangString WEL_TITLE    ${LANG_SIMPCHINESE} "欢迎安装 ${PRODUCT_NAME} ${VERSION}"
LangString WEL_TITLE    ${LANG_ENGLISH}     "Welcome to ${PRODUCT_NAME} ${VERSION}"
!if "${ARCH}" == "arm64"
  LangString WEL_TEXT   ${LANG_SIMPCHINESE} "本安装包面向搭载 Windows 11 的 ARM64 设备。$\r$\n$\r$\n安装内容：Wireless Battery ZH 主程序、HeadsetControl 组件、许可证与第三方声明。$\r$\n$\r$\n说明：程序目前没有原生 ARM64 构建，这里安装的是 x64 版本，在 Windows 11 on ARM 上通过系统内置的 x64 仿真运行。$\r$\n$\r$\n将创建开始菜单快捷方式与卸载项，桌面快捷方式可选。"
  LangString WEL_TEXT   ${LANG_ENGLISH}     "This package targets ARM64 devices running Windows 11.$\r$\n$\r$\nIt installs the Wireless Battery ZH application, the HeadsetControl component, the license and third-party notices.$\r$\n$\r$\nNote: no native ARM64 build exists yet, so the x64 build is installed and runs through the x64 emulation built into Windows 11 on ARM.$\r$\n$\r$\nA Start menu shortcut and an uninstall entry are created; a desktop shortcut is optional."
!else
  LangString WEL_TEXT   ${LANG_SIMPCHINESE} "本安装包面向 Windows 10 / Windows 11 64 位（x64）系统。$\r$\n$\r$\n安装内容：Wireless Battery ZH 主程序、HeadsetControl 组件、许可证与第三方声明。$\r$\n$\r$\n将创建开始菜单快捷方式与卸载项，桌面快捷方式可选。安装包与程序均未做代码签名，首次运行时如遇 SmartScreen 提示，请选择“更多信息 → 仍要运行”。"
  LangString WEL_TEXT   ${LANG_ENGLISH}     "This package targets Windows 10 / Windows 11 64-bit (x64).$\r$\n$\r$\nIt installs the Wireless Battery ZH application, the HeadsetControl component, the license and third-party notices.$\r$\n$\r$\nA Start menu shortcut and an uninstall entry are created; a desktop shortcut is optional. Neither the setup nor the application is code-signed; if SmartScreen appears on first run, choose More info > Run anyway."
!endif
LangString LIC_ACCEPT  ${LANG_SIMPCHINESE} "我接受许可证协议中的条款(&A)"
LangString LIC_ACCEPT  ${LANG_ENGLISH}     "I &accept the terms in the License Agreement"
LangString DIR_TEXT    ${LANG_SIMPCHINESE} "选择 ${PRODUCT_NAME} 的安装位置。写入 Program Files 需要管理员权限。"
LangString DIR_TEXT    ${LANG_ENGLISH}     "Choose where to install ${PRODUCT_NAME}. Writing to Program Files requires administrator rights."
LangString FIN_RUN     ${LANG_SIMPCHINESE} "立即运行 ${PRODUCT_NAME}"
LangString FIN_RUN     ${LANG_ENGLISH}     "Run ${PRODUCT_NAME} now"
LangString FIN_LINK    ${LANG_SIMPCHINESE} "访问项目主页"
LangString FIN_LINK    ${LANG_ENGLISH}     "Visit the project page"

LangString SEC_APP     ${LANG_SIMPCHINESE} "主程序（必需）"
LangString SEC_APP     ${LANG_ENGLISH}     "Application (required)"
LangString SEC_APP_D   ${LANG_SIMPCHINESE} "安装 Wireless Battery ZH 主程序、HeadsetControl 组件、GPL 许可证与第三方声明。"
LangString SEC_APP_D   ${LANG_ENGLISH}     "Installs the Wireless Battery ZH application, the HeadsetControl component, the GPL license and third-party notices."
LangString SEC_DESK    ${LANG_SIMPCHINESE} "创建桌面快捷方式"
LangString SEC_DESK    ${LANG_ENGLISH}     "Create a desktop shortcut"
LangString SEC_DESK_D  ${LANG_SIMPCHINESE} "在桌面放置 ${PRODUCT_NAME} 的快捷方式。"
LangString SEC_DESK_D  ${LANG_ENGLISH}     "Place a ${PRODUCT_NAME} shortcut on the desktop."
LangString LNK_UNINST  ${LANG_SIMPCHINESE} "卸载 ${PRODUCT_SHORT}"
LangString LNK_UNINST  ${LANG_ENGLISH}     "Uninstall ${PRODUCT_SHORT}"

LangString MSG_NOT64   ${LANG_SIMPCHINESE} "${PRODUCT_NAME} 需要 64 位 Windows。"
LangString MSG_NOT64   ${LANG_ENGLISH}     "${PRODUCT_NAME} requires 64-bit Windows."
LangString MSG_NOTARM  ${LANG_SIMPCHINESE} "当前系统不是 ARM64。$\r$\n$\r$\n这个安装包是为 Windows 11 on ARM 准备的，安装的文件与 x64 版完全相同。$\r$\n$\r$\n是否继续安装？"
LangString MSG_NOTARM  ${LANG_ENGLISH}     "This system is not ARM64.$\r$\n$\r$\nThis package targets Windows 11 on ARM; it installs exactly the same files as the x64 package.$\r$\n$\r$\nContinue anyway?"
LangString MSG_UNINST  ${LANG_SIMPCHINESE} "确定要卸载 ${PRODUCT_NAME} 及其组件吗？"
LangString MSG_UNINST  ${LANG_ENGLISH}     "Remove ${PRODUCT_NAME} and its components?"

; ------------------------------------------------------------------ init
Function .onInit
  ${IfNot} ${RunningX64}
    MessageBox MB_OK|MB_ICONSTOP "$(MSG_NOT64)"
    Abort
  ${EndIf}
!if "${ARCH}" == "arm64"
  ${IfNot} ${IsNativeARM64}
    MessageBox MB_YESNO|MB_ICONINFORMATION "$(MSG_NOTARM)" /SD IDYES IDYES wbzh_continue
    Abort
    wbzh_continue:
  ${EndIf}
!endif
FunctionEnd

Function un.onInit
  MessageBox MB_YESNO|MB_ICONQUESTION "$(MSG_UNINST)" /SD IDYES IDYES wbzh_un_continue
  Abort
  wbzh_un_continue:
  SetShellVarContext all
  SetRegView 64
FunctionEnd

; -------------------------------------------------------------- sections
Section "$(SEC_APP)" SecApp
  SectionIn RO
  SetShellVarContext all
  SetRegView 64
  SetOutPath "$INSTDIR"
  SetOverwrite try

  ; close a running instance so the binaries can be replaced
  nsExec::Exec 'taskkill /IM "${PRODUCT_EXE}" /F'
  Pop $0

  File "/oname=${PRODUCT_EXE}" "${SRCDIR}\WirelessBattery_zh.exe"
  File "${SRCDIR}\headsetcontrol.exe"
  File "${SRCDIR}\LICENSE.txt"
  File "${SRCDIR}\THIRD_PARTY_NOTICES.txt"

  WriteUninstaller "$INSTDIR\${UNINST_EXE}"

  CreateDirectory "$SMPROGRAMS\${PRODUCT_SHORT}"
  CreateShortcut "$SMPROGRAMS\${PRODUCT_SHORT}\${PRODUCT_SHORT}.lnk" "$INSTDIR\${PRODUCT_EXE}"
  CreateShortcut "$SMPROGRAMS\${PRODUCT_SHORT}\$(LNK_UNINST).lnk" "$INSTDIR\${UNINST_EXE}"

  WriteRegStr   HKLM "${UNINST_KEY}" "DisplayName"         "${PRODUCT_NAME}"
  WriteRegStr   HKLM "${UNINST_KEY}" "DisplayVersion"      "${VERSION}"
  WriteRegStr   HKLM "${UNINST_KEY}" "DisplayIcon"         "$INSTDIR\${PRODUCT_EXE}"
  WriteRegStr   HKLM "${UNINST_KEY}" "Publisher"           "${PRODUCT_PUBLISHER}"
  WriteRegStr   HKLM "${UNINST_KEY}" "URLInfoAbout"        "${PRODUCT_URL}"
  WriteRegStr   HKLM "${UNINST_KEY}" "InstallLocation"     "$INSTDIR"
  WriteRegStr   HKLM "${UNINST_KEY}" "UninstallString"     "$\"$INSTDIR\${UNINST_EXE}$\""
  WriteRegStr   HKLM "${UNINST_KEY}" "QuietUninstallString" "$\"$INSTDIR\${UNINST_EXE}$\" /S"
  WriteRegDWORD HKLM "${UNINST_KEY}" "NoModify" 1
  WriteRegDWORD HKLM "${UNINST_KEY}" "NoRepair" 1
  ${GetSize} "$INSTDIR" "/S=0K" $0 $1 $2
  IntFmt $0 "0x%08X" $0
  WriteRegDWORD HKLM "${UNINST_KEY}" "EstimatedSize" "$0"
  WriteRegStr   HKLM "${UNINST_KEY}" "BuildArch" "${ARCH_LABEL}"
SectionEnd

Section /o "$(SEC_DESK)" SecDesktop
  SetShellVarContext all
  CreateShortcut "$DESKTOP\${PRODUCT_SHORT}.lnk" "$INSTDIR\${PRODUCT_EXE}"
SectionEnd

Section "Uninstall"
  SetShellVarContext all
  SetRegView 64
!ifdef DEBUGLOG
  FileOpen $9 "${DEBUGLOG}" w
  FileWrite $9 "uninstall start, INSTDIR=$INSTDIR, SMPROGRAMS=$SMPROGRAMS$\r$\n"
!endif

  nsExec::Exec 'taskkill /IM "${PRODUCT_EXE}" /F'
  Pop $0
!ifdef DEBUGLOG
  FileWrite $9 "taskkill=$0$\r$\n"
!endif

  Delete "$INSTDIR\${PRODUCT_EXE}"
  Delete "$INSTDIR\headsetcontrol.exe"
  Delete "$INSTDIR\LICENSE.txt"
  Delete "$INSTDIR\THIRD_PARTY_NOTICES.txt"
  Delete "$INSTDIR\${UNINST_EXE}"
  RMDir  "$INSTDIR"
!ifdef DEBUGLOG
  FileWrite $9 "files deleted$\r$\n"
!endif

  Delete "$SMPROGRAMS\${PRODUCT_SHORT}\${PRODUCT_SHORT}.lnk"
  Delete "$SMPROGRAMS\${PRODUCT_SHORT}\$(LNK_UNINST).lnk"
  RMDir  "$SMPROGRAMS\${PRODUCT_SHORT}"
  Delete "$DESKTOP\${PRODUCT_SHORT}.lnk"
!ifdef DEBUGLOG
  FileWrite $9 "shortcuts deleted$\r$\n"
!endif

  DeleteRegKey HKLM "${UNINST_KEY}"
!ifdef DEBUGLOG
  FileWrite $9 "registry deleted$\r$\n"
  FileClose $9
!endif
SectionEnd

; --------------------------------------------------------- descriptions
!insertmacro MUI_FUNCTION_DESCRIPTION_BEGIN
  !insertmacro MUI_DESCRIPTION_TEXT ${SecApp}     "$(SEC_APP_D)"
  !insertmacro MUI_DESCRIPTION_TEXT ${SecDesktop} "$(SEC_DESK_D)"
!insertmacro MUI_FUNCTION_DESCRIPTION_END


