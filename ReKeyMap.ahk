#Requires AutoHotkey v2.0

; 将 CapsLock 映射为 Ctrl
CapsLock::LShift
LShift::RCtrl

!F10::  ; ! 表示 Alt，F10 是功能键
{
    ; 执行关机命令
    ; Shutdown(code):
    ;   1 = 注销
    ;   2 = 关机
    ;   3 = 重启
    ;   5 = 睡眠（可能不支持）
    ;   6 = 完全关机（推荐）
    Shutdown(6)  ; 立即关机并断电
}

SetCapsLockState "AlwaysOff"
