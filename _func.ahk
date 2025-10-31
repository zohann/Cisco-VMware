; ********************************  Автозапуск
AutoRun:
time := A_Hour A_Min
If (A_WDay = 7) || (A_WDay = 1) || (time >= 1800) || (time <= 0700) 
	Return
MsgBox, 4, Автозапуск, Через 10 секунд запускаю Cisco., 10
IfMsgBox, No
    Return
Gosub, CiscoRun
; заменить на мониторинг что подключено, таймер на 3 мин
Sleep, 15000
MsgBox, 4, Автозапуск, Через 30 секунд запускаю VMware., 30
IfMsgBox, No
    Return
Gosub, VMwareRun ; подключение и таймер ожидания подключения VMware
; сообщение о подключении
; розетку на колонки
Return
; ******************************** Отправка сообщения в телеграм
PostMsg(msg_text, parse_mode := "HTML") 
{
	global	
	try {
		msg_api := Format("https://api.telegram.org/bot{1}/sendMessage", bot_token)
		WinHttpObj := ComObjCreate("MSXML2.XMLHTTP.6.0")
		WinHttpObj.Open("POST", msg_api)
		WinHttpObj.SetRequestHeader("User-Agent", "Mozilla/5.0 (Windows NT 6.1; WOW64; rv:54.0) Gecko/20100101 Firefox/54.0")
		WinHttpObj.SetRequestHeader("Content-Type", "application/json; charset=UTF-8")
		mJson := Format("{ ""chat_id"": ""{1}"", ""text"": ""{2}"", ""parse_mode"" : ""{3}"" }", chat_id, msg_text, parse_mode)
		WinHttpObj.Send(mJson)
	} catch {
		MsgBox, 4, Error, Error, 10
	}
}
; ******************************** Перемещение мыши
MouseMoveRandom(x, y) {
	Random, xRand, 100, %x%
	Random, yRand, 100, %y%
	MouseMove, %xRand%, %yRand%
}
; ******************************** Клик на панели задач
ClickedToTaskbar(xTaskbar, yMaxComp) {
	Sleep, 200
	Click, %xTaskbar%, %yMaxComp%
}
; ********************************  Проверка времени окончания рабочего дня / начала обеда
WorkDayEnd() {
	time := A_Hour A_Min
	If (time = 1300)
		PostMsg("Время обедать, компьютер можно выключить!")
	Else If (time >= 1800 && time <= 1803) || (time >= 1300 && time <= 1303)
		SoundPlay, %A_ScriptDir%\Windows Pop-up Blocked.wav
	Else If (time = 1800)
		PostMsg("Рабочий день окончен, компьютер можно выключить!")
	Else If (A_Min = 30) || (A_Min = 00)
		PostMsg("Check connection")
}
; ******************************** Запуск и ожидание программы
RunAndWaitWindow(file, title) {
	Run, %file%
	WinWait, %title%, , 10
	if ErrorLevel
		{
		MsgBox, Истекло время ожидания %title%
		Return 0
		}
	WinActivate, %title%
	Return 1
}