; ******************************** Запуск VMware
VMwareRun:
	IfWinNotExist, %TitleVMware%
		{
		If RunAndWaitWindow(FileVMware, TitleVMware) = 0			
			Return
		}
	Else
		WinActivate, %TitleVMware%
		
	IfWinNotExist, Login
		{
		Loop, 3
			{
			ButtonClick(TitleVMware, "VMware Horizon Client Image Item1", 2)
			WinWait, Login, , 5
			if ErrorLevel
				{				
				WinGetText, tx, %title%
				IfInString, tx, resolve host name
					Send, {Escape}				
				If A_Index = 3
					{
					MsgBox, Истекло время ожидания Login
					Return
					}
				}
			Else
				{
				Break
				}
			}
		}
	WinActivate, Login
	ControlSetText, Edit2, %Pass%, Login
	ButtonClick("Login", "Button2", 1)
	t1 = 0 ; счетчик времени подключения
	SetTimer, TimerComp, 15000
Return