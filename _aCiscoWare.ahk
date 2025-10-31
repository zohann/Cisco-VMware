#Persistent
#SingleInstance ignore
FileEncoding, UTF-8
SetTitleMatchMode, 2
; ******************************** Compiler
; "E:\INSTALLED PROGRAMS\PROGRAMS\AutoHotkey\Compiler github\Ahk2Exe.ahk" /in "_aCiscoWare.ahk" /icon ws_diag.exe
; ********************************
Title = Cisco Connect
Comp = comp_pool_ufa2
TitleCisco = Cisco AnyConnect Secure Mobility Client
TitleCiscoLogin = Cisco AnyConnect | anyconnect.mosoblbank.ru
TitleVMware = VMware Horizon Client
TitleKey = Запрос разрешения на использование ключа
TitleSecurity = Безопасность Windows
PathProgramFiles := A_ProgramFiles . (A_PtrSize=8 ? " (x86)" : "")
FileCisco = %PathProgramFiles%\Cisco\Cisco AnyConnect Secure Mobility Client\vpnui.exe
FileVMware = %PathProgramFiles%\VMware\VMware Horizon View Client\vmware-view.exe
Pass = 2cs4fNEa ; 8765iuyt! ; 4esz5rdx! ; KhQC4vVZ
Pin = 1Qazwsxedc
; ********************************
bot_token = 1047659691:AAHmdTA4bkDDtLzHHTdEywwTvPIL-Jmsg80
chat_id = 453600428
; ********************************
n = 0
nMax = 5 ;  используется вTimerMouse
x0 = 160 ;  используется вTimerMouse
ww = 150
posx := A_ScreenWidth - ww
posy := A_ScreenHeight / 2
Monitoring = 0 ; состояние Checkbox
Mouse = 0 ; состояние Checkbox
AutoRunCheck := 1 ; метка запуска программы
; ********************************
Показать:
IfWinExist, %Title% 
	{
	AutoRunCheck = 0 ; смена метки для отмены запуска при скрытии/показе
	Goto GuiClose
	}
; ******************************** Menu
Menu, Tray, Tip, %Title%
Menu, Tray, NoStandard
Menu, Tray, add, Показать
Menu, Tray, Default, Показать
Menu, Tray, add, Выход
Menu, Tray, Click, 1
; ******************************** Gui
Gui, -Resize ToolWindow +AlwaysOnTop
Gui, Add, GroupBox, Section x5 y5 w%ww% h46, Connection
Gui, Add, Button, gCiscoRun Default xs+10 ys+15 w60, Cisco ; _button.ahk
Gui, Add, Button, gVMwareRun x+10 w60, VMware ; _button.ahk
Gui, Add, GroupBox, Section xs y+10 w%ww% h50
Gui, Add, Checkbox, xs+10 ys+12 gMonitoring vMonitoring Checked%Monitoring%, Monitoring (Telegram)
Gui, Add, Checkbox, xs+10 y+5 gMouse vMouse Checked%Mouse%, Mouse move
Gui, Add, Button, x5 y+15 w60 gВыход, Close
Gui, Show, x%posx% y%posy%, %Title%
WinGetPos, x, y, Width, Height, %Title%
posx := A_ScreenWidth - Width - 10
Gui, Show, x%posx% y%posy%, %Title%
IfWinNotExist, %Comp%
	If AutoRunCheck = 1
		Gosub, AutoRun
Return
; ********************************	
GuiClose:
Gui, Destroy
Return
; ********************************
Выход:
	ExitApp
; ********************************	
#Include, %A_ScriptDir%\_cisco.ahk
#Include, %A_ScriptDir%\_vmware.ahk
#Include, %A_ScriptDir%\_timer.ahk
#Include, %A_ScriptDir%\_button.ahk
#Include, %A_ScriptDir%\_Func.ahk
#Include, %A_ScriptDir%\_telegram_test.ahk
#Include, %A_ScriptDir%\_telegram_test_photo.ahk
; ********************************
#SC029::Reload
#0::ListVars
#9::ListLines