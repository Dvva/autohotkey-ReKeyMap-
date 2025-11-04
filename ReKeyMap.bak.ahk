#Requires AutoHotkey v2.0

; 初始化变量
global TabPressed := false
global PrevPressKeyTick := 0
global HasSendKey := false

$Tab:: {
    global TabPressed := true
}

$Tab UP:: {
        global TabPressed := false
    global HasSendKey
    if !HasSendKey
        SendInput("{Tab}")
    HasSendKey := false
}


$h:: PressOtherKey("h")
$j:: PressOtherKey("j")
$k:: PressOtherKey("k")
$l:: PressOtherKey("l")


PressOtherKey(PressKey) {
    global TabPressed
    global HasSendKey
    if !TabPressed
        return SendInput("{" PressKey "}")
    if PressKey == "h"
        return SendInput("{Left}")
    if PressKey == "j"
        return SendInput("{Down}")
    if PressKey == "k"
        return SendInput("{Up}")
    if PressKey == "l"
        return SendInput("{Right}")
    HasSendKey := true
}


; 将 CapsLock 映射为 Ctrl
CapsLock::Ctrl








