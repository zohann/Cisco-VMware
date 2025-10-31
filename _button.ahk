; ******************************** Запуск Cisco
CiscoRun:
	IfWinExist, %TitleCiscoLogin%
		CiscoWritePass()
	Else
		If CiscoButtonClick("Disconnect") = 1
			{
			CiscoKeyWindow() ; Запрос разрешения на использование ключа	
			if SmartPin() = 0 ; запрос пин-кода
				{
				PostMsg("Pin Out Cisco AnyConnect")
				MsgBox, Pin Out Cisco AnyConnect
				SoundPlay, %A_ScriptDir%\Windows Critical Stop.wav
				}
			If CiscoWritePass() = 1
				ButtonClick(TitleCiscoLogin, "Button1", 1)
			Else
				{
				PostMsg("TimeOff Cisco AnyConnect")
				MsgBox, TimeOff %TitleCiscoLogin%
				SoundPlay, %A_ScriptDir%\Windows Critical Stop.wav
				}
			}
		Else
			TrayTip,, уже запущено!
Return
; ******************************** 10000 - 10 сек, 60000 - 1 мин, 300000 - 5 мин
Monitoring:
	Gui, Submit, NoHide
	If Monitoring = 1
		SetTimer, TimerMonitoring, 60000 ; 1 мин
	Else
		SetTimer, TimerMonitoring, Off
Return
; ******************************** 
Mouse:
	Gui, Submit, NoHide
	If Mouse = 1
		SetTimer, TimerMouse, 300000
	Else
		SetTimer, TimerMouse, Off
Return