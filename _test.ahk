#1::
; url(url) {
    ; ComObjError(false)
    ; whr := ComObjCreate("WinHttp.WinHttpRequest.5.1")
    ; whr.Open("GET", url, false)
    ; whr.SetRequestHeader("User-Agent", "Mozilla/5.0 (compatible; MSIE 9.0; Windows NT 6.1; WOW64; Trident/5.0)")
    ; whr.SetRequestHeader("Referer", url)
    ; whr.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded")
    ; whr.Send()
    ; whr.WaitForResponse()
    ; return whr.ResponseText
; }
; request := curl("http://you-domain.ru/file.php?login=" login "&password=" pasword")
; MsgBox, % reques

url = https://rutracker.org/forum/tracker.php
whr := ComObjCreate("WinHttp.WinHttpRequest.5.1")
whr.Open("GET", url, false)
whr.SetRequestHeader("User-Agent", "Mozilla/5.0 (compatible; MSIE 9.0; Windows NT 6.1; WOW64; Trident/5.0)")
whr.SetRequestHeader("Referer", url)
whr.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded")
whr.Send()
whr.WaitForResponse()
ResponseText := whr.ResponseText
MsgBox, %ResponseText%
; whr.ResponseText
; Zohann
; password = c9vmmf8f
; request := curl("http://you-domain.ru/file.php?login=" login "&password=" password)
return