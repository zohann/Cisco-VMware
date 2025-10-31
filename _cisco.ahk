; ******************************** Ввод пароля
CiscoWritePass() {
	global
	WinWait, %TitleCiscoLogin%, , 5
	If (ErrorLevel = 0) {		
		IfWinExist, %TitleCiscoLogin%
			WinActivate, %TitleCiscoLogin%
		Else
			Return 0
		ControlSetText, Edit2, %Pass%, %TitleCiscoLogin%
		Return 1
	}
	Return 0
}
; ******************************** Cisco button "Connect"
CiscoButtonClick(textInButon) {
	global
	Gui, Submit, NoHide
	If RunAndWaitWindow(FileCisco, TitleCisco) = 0
		Return 0	
	ControlGetText, txButton, Button1, %TitleCisco%
	If txButton = %textInButon%
		Return 0
	ButtonClick(TitleCisco, "Button1", 1)
	Return 1
}
; ******************************** Запрос пин-кода
SmartPin() {
	global
	WinWait, %TitleSecurity%, , 5
	if (ErrorLevel <> 1) {
		WinActivate, %TitleSecurity%
		Sleep, 300
			ControlSetText, Edit1, %Pin%, %TitleSecurity%
		Sleep, 300
		ButtonClick(TitleSecurity, "Button2", 1)
		}
	Sleep, 500	
	Return 1	
}
; ******************************** Запрос разрешения на использование ключа	
CiscoKeyWindow() {
	global
	WinWait, %TitleKey%, , 10
	If (ErrorLevel = 0) {
		ButtonClick(TitleKey, "Button1", 1)
		Sleep 300
		ButtonClick(TitleKey, "Button3", 1)
		Sleep 300
	}
}
; ********************************	
ButtonClick(Title, ButtonName, n) {
	WinActivate, %Title%
	ControlGetPos, x, y, w, h, %ButtonName%, %Title%
	x := x + w/2
	y := y + h/2
	Click, %x%, %y%, %n%
}