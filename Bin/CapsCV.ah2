#Requires AutoHotkey v2.0
#SingleInstance Force

; ==========================================
    CapsLock & c:: CapsCopy()
    CapsLock & x:: CapsCut()
    CapsLock & v:: CapsPause()
; ==========================================

; 存储额外剪贴板内容的全局变量
global extraClipboard := ""

; 复制
CapsCopy(){
    global extraClipboard
    ; 保存当前剪贴板
    clipSaved := ClipboardAll()
    A_Clipboard := ""
    
    ; 复制选中内容
    Send("^c")
    if ClipWait(0.5) {
        extraClipboard := A_Clipboard
        ; 可选：显示提示
        ToolTip("已复制到独立剪贴板")
        SetTimer(() => ToolTip(), -1000)
    }
    
    ; 恢复原剪贴板
    A_Clipboard := clipSaved
    clipSaved := ""
}

; 剪切
CapsCut(){
    global extraClipboard
    ; 保存当前剪贴板
    clipSaved := ClipboardAll()
    A_Clipboard := ""
    
    ; 复制选中内容
    Send("^x")
    if ClipWait(0.5) {
        extraClipboard := A_Clipboard
        ; 可选：显示提示
        ToolTip("已复制到独立剪贴板")
        SetTimer(() => ToolTip(), -1000)
    }
    
    ; 恢复原剪贴板
    A_Clipboard := clipSaved
    clipSaved := ""
}

; 粘贴
CapsPause(){
    global extraClipboard
    if (extraClipboard = "") {
        ToolTip("独立剪贴板为空")
        SetTimer(() => ToolTip(), -1000)
        return
    }
    
    ; 保存当前剪贴板
    SendText(extraClipboard)
    Sleep(100)
}