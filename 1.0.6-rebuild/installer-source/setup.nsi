Unicode true
!ifndef APP_VERSION
!define APP_VERSION "1.0.4"
!endif
Name "Netory ${APP_VERSION} Setup"
VIProductVersion "${APP_VERSION}.0"
VIAddVersionKey "ProductName" "Netory"
VIAddVersionKey "CompanyName" "Netory"
VIAddVersionKey "ProductVersion" "${APP_VERSION}"
VIAddVersionKey "FileVersion" "${APP_VERSION}.0"
VIAddVersionKey "FileDescription" "Netory Windows installer"
VIAddVersionKey "LegalCopyright" "Netory"
OutFile "${OUTPUT_EXE}"
Icon "${__FILEDIR__}/Netory.ico"
RequestExecutionLevel admin
SetCompressor zlib
ShowInstDetails show
!include "x64.nsh"
!include "MUI2.nsh"
!define MUI_ICON "${__FILEDIR__}/Netory.ico"
!define MUI_ABORTWARNING
!define MUI_WELCOMEPAGE_TEXT "This wizard installs or updates Netory with its bundled offline runtime.$\r$\n$\r$\nSetup will open a configuration window to choose storage, an administrator account, network access and optional HTTPS. Existing managed installations keep their data and license.$\r$\n$\r$\nNetory runs as a Windows service. A local-network firewall rule is added only if you enable LAN access."
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_TEXT "Setup has closed. If you completed configuration, open Netory from the Start menu. If you cancelled configuration, run this installer again when ready."
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_LANGUAGE "English"
Section
  ${IfNot} ${RunningX64}
    MessageBox MB_ICONSTOP "Netory requires 64-bit Windows."
    SetErrorLevel 1
    Quit
  ${EndIf}
  InitPluginsDir
  SetOutPath "$PLUGINSDIR\NetorySetup"
  DetailPrint "Extracting the bundled Netory application and prerequisites..."
  File /r "${BUNDLE_DIR}/*"
  DetailPrint "Opening Netory configuration. Complete or cancel that window to continue."
  ClearErrors
  ExecWait '"$WINDIR\Sysnative\WindowsPowerShell\v1.0\powershell.exe" -STA -NoProfile -ExecutionPolicy RemoteSigned -File "$PLUGINSDIR\NetorySetup\Setup.ps1"' $0
  IfErrors launch_failed
  IntCmp $0 0 done
  MessageBox MB_ICONSTOP "Netory configuration failed (exit $0). Your organization may require signed PowerShell scripts. Contact your administrator if script execution is blocked."
  SetErrorLevel $0
  Abort
launch_failed:
  MessageBox MB_ICONSTOP "Netory could not start Windows PowerShell. Setup requires 64-bit Windows PowerShell 5.1."
  SetErrorLevel 1
  Abort
done:
SectionEnd
