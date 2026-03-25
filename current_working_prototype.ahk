#Requires AutoHotkey v2.0
#SingleInstance Force

; ---------------------------------------------------------
; 1. INITIALIZE
; ---------------------------------------------------------
global NavMode := false
global r_shift_tapped := false

CapsLock::Backspace
Pause::Reload() ; Emergency reset

; ---------------------------------------------------------
; 2. THE SEQUENTIAL TOGGLE (R-Shift -> L-Shift)
; ---------------------------------------------------------

~RShift Up::
{
    global r_shift_tapped := true
    ; You have 500ms to hit L-Shift after releasing R-Shift
    SetTimer(ResetHandshake, -500) 
}

~LShift Up::
{
    global r_shift_tapped, NavMode
    if (r_shift_tapped) {
        NavMode := !NavMode
        ToolTip("TOGGLE: " (NavMode ? "NAV" : "INSERT"), 500, 500, 1)
        SetTimer(() => ToolTip(,,,1), -1000)
        r_shift_tapped := false ; Reset immediately
    }
}

ResetHandshake() {
    global r_shift_tapped := false
}


#HotIf NavMode

; --- TAB TELEPORTATION (1-9 -> Alt+1-9) ---
1::!1
2::!2
3::!3
4::!4
5::!5
6::!6
7::!7
8::!8
9::!9
0::!0

; --- RIGHT HAND: MOVEMENT ---
i::Up
j::Left
l::Right
,::Down      

k::Enter     ; The 'Return' key
u::^z        ; Undo
r::^y        ; Redo
h::Home
SC027::End   ; ';' key

; --- LEFT HAND: SURGICAL EDITOR ---
d::^d        ; Select Multi-Cursor
s::Send "^k"        ; Start Chord 
a::^a        ; Select All
f::^f        ; Find/Search

x::^x        ; Cut
c::^c        ; Copy
v::^v        ; Paste

q::^/        ; Comment Toggle
o::Delete    ; Forward delete
e::Backspace ; Extra Left-Hand Backspace in NavMode

; --- QUICK EXIT ---
w::
Esc::
{
    global NavMode := false
    ToolTip("INSERT MODE")
    SetTimer(() => ToolTip(), -1000)
}

#HotIf