#Requires AutoHotkey v2.0
#SingleInstance Force

; github.com\DXSECN\DXS-AHK
; ---------------------------------------------------------------------
; # 外部依赖
; ---------------------------------------------------------------------
; # 自定义依赖
global Loader := true
; ---------------------------------------------------------------------
; # 基本功能
CapsLock & F5::Reload() ; # CapsLock + F5 重载脚本
CapsLock & P::Suspend() ;2026/6/22026/6/2 # CapsLock + P 暂停脚本
; ---------------------------------------------------------------------
; # 基础功能组件
#Include CapsBaseKey.ah2 ; # 基础按键映射
#Include CapsCV.ah2 ; # Capslock 独立剪贴板
#Include KeyToMouse.ah2 ; # 键盘模拟鼠标
#Include CapsClick.ah2 ; # Capslock 鼠标连点
#Include CapsCaculator.ah2 ; # 计算器
; ---------------------------------------------------------------------
; # 自定义功能加载
<<<<<<< Updated upstream
#include ..\Core\FunctionCore.ah2 ; # 自定义函数功能核心
CapsLock & T::CapsTody() ; # CapsLock + T 显示当前时间
; ---------------------------------------------------------------------
; # 其他功能组件
; # 窗口托盘化
#include ..\Modules\TrayedWindow.ah2
CapsLock & \::TrayedWindow() ; # CapsLock + \ 最小化窗口到托盘
=======
#Include ..\Core\FunctionCore.ah2 ; # 自定义函数功能核心
CapsLock & T::CapsTody() ; # 显示当前时间
; ---------------------------------------------------------------------
; # 其他功能组件
; # 窗口托盘化
#Include ..\Modules\TrayedWindow.ah2
CapsLock & F4::TrayedWindow() ; # 最小化窗口到托盘
>>>>>>> Stashed changes
; ---------------------------------------------------------------------