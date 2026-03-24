#Requires AutoHotkey v2.0
#SingleInstance Force

; ---------------------------------------------------------
; 1. PERMANENT IDENTITY SWAP
; ---------------------------------------------------------
CapsLock::Backspace

global NavMode := false

; ---------------------------------------------------------
; 2. THE CLEAN TOGGLE: Shift + Space
; ---------------------------------------------------------
+Space::
{
    global NavMode := !NavMode
    ToolTip(NavMode ? "NAV MODE" : "INSERT MODE")
    SetTimer () => ToolTip(), -1000
}

; ---------------------------------------------------------
; 3. THE PURE REMAPS (Identity Swapping)
; ---------------------------------------------------------
#HotIf NavMode and WinActive("ahk_exe Code.exe")

; Pure remaps automatically handle Ctrl, Shift, and Alt 
; because the OS thinks 'i' IS 'Up'.
i::Up
j::Left
k::Down
l::Right

; Simple History
u::^z
r::^y

; Boundaries & Anchors
h::Home
SC027::End
m::Backspace
/::Enter

; The Quick Exit (Tapping 'f' alone)
f::
{
    global NavMode := false
    ToolTip("INSERT MODE")
    SetTimer () => ToolTip(), -1000
}

#HotIf