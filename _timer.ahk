; ******************************** Таймер движения мыши
TimerMouse:
IfWinExist, %Comp%
	{
	Random, sec, 2000, 5000
	Sleep, %sec%
	WinActivate, %Comp%
	WinGetPos, X, Y, Width, Height, %Comp%
	xMaxComp := Width - 50
	yMaxComp := Height - 25
	n := n + 1
	xTaskbar := x0 * n	
	ClickedToTaskbar(xTaskbar, yMaxComp)
	MouseMoveRandom(xMaxComp, yMaxComp)
	If n = %nMax%
		n = 0
	SoundPlay, %A_ScriptDir%\Effect_Tick.wav
	}
Return
; ******************************** Таймер подключения VMware
TimerComp:
	IfWinExist, %TitleVMware%
		{
		WinGetText, tx, %TitleVMware%
		IfInString, tx, The Connection Server is preparing the desktop
			{
			t1 := t1 + 1 
			TrayTip,, Loading (%t1%)
			if t1 = 3
				{
				TrayTip,, Restart
				SetTimer, TimerComp, Off
				WinClose, %TitleVMware%
				Sleep, 500
				Gosub, VMwareRun
				}
			}
		IfInString, tx, The assigned desktop source for this desktop is not currently available
			{
			t1 := t1 + 1 
			TrayTip,, Loading (%t1%)
			if t1 = 3
				{
				TrayTip,, Restart
				SetTimer, TimerComp, Off
				WinClose, %TitleVMware%
				Sleep, 500
				Gosub, VMwareRun
				}
			}
		IfInString, tx, The View agent reports that this desktop source is still starting up
			{
			t1 := t1 + 1 
			TrayTip,, Loading (%t1%)
			if t1 = 3
				{
				TrayTip,, Restart
				SetTimer, TimerComp, Off
				WinClose, %TitleVMware%
				Sleep, 500
				Gosub, VMwareRun
				}
			}		
		}
	Else
		{
		IfWinExist, %Comp%
			TrayTip,, Connection is Good!
			Control, Check,, Button5, %Title%
			Control, Check,, Button6, %Title%
			SetTimer, TimerComp, Off
		}
Return
; ******************************** Таймер проверки наличия окна
TimerMonitoring:	
	IfWinNotExist, %Comp%
		{
		Control, Uncheck,, Button5, %Title%
		Control, Uncheck,, Button6, %Title%
		SoundPlay, %A_ScriptDir%\Windows Critical Stop.wav
		SetTimer, TimerMonitoring, Off
		PostMsg("<b>WM connetion is lost!</b>\nTimer off!")
		}
	Else
		WorkDayEnd() ; проверка времени окончания рабочего дня
Return