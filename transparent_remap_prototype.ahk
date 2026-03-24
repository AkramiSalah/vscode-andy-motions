#Requires AutoHotkey v2.0
#SingleInstance Force

; Only active in VS Code
#HotIf WinActive("ahk_exe Code.exe")

; ---------------------------------------------------------
; THE INTRINSIC NAV LAYER (Space + JKL; = Arrows)
; ---------------------------------------------------------
; {Blind} ensures that if you hold Ctrl, Shift, or Alt, 
; they stay held when the Arrow is sent.

Space & j::Send("{Blind}{Left}")
Space & k::Send("{Blind}{Down}")
Space & l::Send("{Blind}{Up}")
Space & SC027::Send("{Blind}{Right}")

; ---------------------------------------------------------
; THE BOUNDARY LAYER (Ctrl + Shift + J/;)
; Keeping these because they are your custom "Home/End"
; ---------------------------------------------------------
^+j::Send("{Home}")
^+SC027::Send("{End}")

; ---------------------------------------------------------
; THE MAGIC: SPACE-ON-RELEASE
; ---------------------------------------------------------
*Space::
{
    if !KeyWait("Space", "T0.2") {
        return
    }
    if (A_PriorKey = "Space") {
        Send("{Space}")
    }
}

#HotIf ; Reset context