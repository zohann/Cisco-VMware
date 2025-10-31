#1:: ; ******************************** Telegram test
	bot_token_test = 1047659691:AAHmdTA4bkDDtLzHHTdEywwTvPIL-Jmsg80
	chat_id_test = 453600428
	
	; Зайдуллина
	; bot_token_test = 1486076426:AAHa-LgME6s8yR2vmzP51u5eBAZ7LCdhClA
	; chat_id_test = 1067818024
	
	
; https://www.fileformat.info/info/emoji/images.htm
	msg_text = \uD83D\uDE31
	msg_text = \uD83D\uDE00
	msg_text = \uD83D\uDE26
	msg_text := Chr(0x263E)

	parse_mode := "HTML"
	msg_api := Format("https://api.telegram.org/bot{1}/sendMessage", bot_token_test)
	WinHttpObj := ComObjCreate("MSXML2.XMLHTTP.6.0")
	WinHttpObj.Open("POST", msg_api)
	WinHttpObj.SetRequestHeader("User-Agent", "Mozilla/5.0 (Windows NT 6.1; WOW64; rv:54.0) Gecko/20100101 Firefox/54.0")
	WinHttpObj.SetRequestHeader("Content-Type", "application/json; charset=UTF-8")
	mJson := Format("{ ""chat_id"": ""{1}"", ""text"": ""{2}"", ""parse_mode"" : ""{3}"" }", chat_id_test, msg_text, parse_mode)
	WinHttpObj.Send(mJson)
Return

#2:: ; ******************************** Telegram test
	bot_token_test = 1047659691:AAHmdTA4bkDDtLzHHTdEywwTvPIL-Jmsg80
	chat_id_test = 453600428
	path = E:\INSTALLED PROGRAMS\PROGRAMS\AutoHotkey\Скрипты\Cisco&VMware\test.png	
	runwait, curl -X POST https://api.telegram.org/%bot_token_test%/sendPhoto -F chat_id=%chat_id_test% -F photo="%path%", , Hide
Return

; path = E:\INSTALLED PROGRAMS\PROGRAMS\AutoHotkey\Скрипты\Cisco&VMware\test.png
; runwait, curl -X POST https://api.telegram.org/%Telegram_Token%/sendPhoto -F chat_id=%Telegram_ChatID% -F photo="@%path%", , Hide