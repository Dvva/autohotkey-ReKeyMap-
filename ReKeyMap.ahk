#Requires AutoHotkey v2.0
#SingleInstance Force

; data  { "a", "#a", }

; 将 CapsLock 映射为 Ctrl
CapsLock::LShift
LShift::RCtrl

; todo 修饰键重映射
; LShift        Ctrl
; LCtrl         None
; LWin          None
; =====
; Fn            RAlt
; RAlt          None
; todo 变按键
; Tab       h,j,k,l  ->  left,down,up,right, Enter -> 切换大小写
; Ctrl      单击:Esc,           BackSpace -> Delect
; LRShift   单击:切换输入法
~$LCtrl:: {

}

; CapsLock 按键状态
global CapsLockStatus := 0
global SwitchInput := "+{Alt}"
; Shutdonw_Code
global Shutdown_Logoff := 1
global Shutdown_Shutdown := 2
global Shutdown_Reboot := 3
global Shutdown_Sleep := 5
global Shutdown_PowerRoff := 6

global WIN_HWDM := "hwdn"
global WIN_CLASS := "class"
global WIN_PID := "pid"
global WIN_PATH := ""
global WIN_PROCESS := "process"

$i:: {
    SetCapsLock()
}

global FoustWin := "A"

global ImSelect_Path := "D:\__\im-select.exe"

global WinBlack名单 := []

; 将无效的窗口写入窗口黑名当中屏蔽
GetSystemWinToBlack() {
    global WinBlack名单


}

; GetWinFuncList 获取窗口的函数列表, 会按序粘贴
; ProcessText 对获取到的文本处理, 并合并为
; 获取当前焦点窗口属性并复制到剪贴板中
GetWinToClipbosta(GetWinFunList := [], ProcessText := nullFunc(text) => (text)) {
    global FoustWin
    result := ""
    ; 隐藏错误异常
    try {
        for Func in GetWinFunList {
            result .= ProcessText(Func(FoustWin))
            if "error"
                message := "没有找到焦点窗口"
        }
    } catch Error as e {

    }
    A_Clipboard := result
}

; 模拟按下 CaspLock 功能
SetCapsLock(toggle := unset) {
    global CapsLockStatus
    if !IsSet(toggle) {
        CapsLockStatus := !CapsLockStatus
        return SetCapsLock(CapsLockStatus)
    }
    SetCapsLockState(toggle)
    if !toggle
        SetCapsLockState("AlwaysOff")
}

; todo 按键映射的配置写入 yaml 文件中


; todo wigt
; 搜索框
; 能够用标题或 id 的方式匹配窗口
; 将文本写入 rime 词库


; todo 全屏窗口默认为游戏, 可以添加黑白名单
IsFullScreenWindow(hwnd := WinExist("A")) {
}

; todo 将配置写入文件中
SetCapsLockState "AlwaysOff"

; todo 获取当前软件的输入法, 1:中文, 0:英文
GetInpurtStauts() {
}

; todo 将复制文本格式化并存入某处, 最好有个显眼的标记
; 剪贴板历史存放文件有个框, 可以修改匹配表达式
