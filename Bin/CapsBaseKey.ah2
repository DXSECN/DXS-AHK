#Requires AutoHotkey v2.0
#SingleInstance Force

CapsLock & 1::Send("{Numpad1}")
CapsLock & 2::Send("{Numpad2}")
CapsLock & 3::Send("{Numpad3}")
CapsLock & 4::Send("{Numpad4}")
CapsLock & 5::Send("{Numpad5}")
CapsLock & 6::Send("{Numpad6}")
CapsLock & 7::Send("{Numpad7}")
CapsLock & 8::Send("{Numpad8}")
CapsLock & 9::Send("{Numpad9}")
CapsLock & 0::Send("{Numpad0}")
CapsLock & .::Send("{NumpadDot}")
CapsLock & /::Send("{NumpadDiv}")
CapsLock & +::Send("{NumpadAdd}")
CapsLock & -::Send("{NumpadSub}")
CapsLock & Space::Send("{NumpadEnter}")
CapsLock & `::Send("{Delete}")
CapsLock & Z::Send("{Backspace}")
CapsLock & `;::Send("{Text}_")

CapsLock & WheelUp::Send("{PgUp}")
CapsLock & WheelDown::Send("{PgDn}")
 
#HotIf GetKeyState("LAlt", "P")
CapsLock & MButton::Volume_Mute             ; LAlt + 滚轮上 -> 静音
CapsLock & WheelUp::Volume_Up               ; LAlt + 滚轮上 -> 音量加
CapsLock & WheelDown::Volume_Down           ; LAlt + 滚轮下 -> 音量减
CapsLock & WheelLeft::Send("#^{Left}")      ; LAlt + 滚轮左 -> 窗口左移
CapsLock & WheelRight::Send("#^{Right}")    ; LAlt + 滚轮右 -> 窗口右移
CapsLock & W::Send("{Up}") 
CapsLock & S::Send("{Down}")
CapsLock & A::Send("{Left}")
CapsLock & D::Send("{Right}")
#HotIf 

Alt & `::Send("{Esc}")