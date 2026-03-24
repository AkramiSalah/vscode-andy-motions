#IfWinActive ahk_exe Code.exe  ; Only works when VS Code is open

; --- THE ARROW LAYER (Alt + JKL;) ---
!j::Send {Left}      ; Alt + J = Left
!k::Send {Down}      ; Alt + K = Down
!l::Send {Up}        ; Alt + L = Up
!;::Send {Right}     ; Alt + ; = Right

; --- THE SELECTION LAYER (Alt + Shift + JKL;) ---
!+j::Send +{Left}    ; Alt + Shift + J = Select Left
!+k::Send +{Down}    ; Alt + Shift + K = Select Down
!+l::Send +{Up}      ; Alt + Shift + L = Select Up
!+;::Send +{Right}   ; Alt + Shift + ; = Select Right

; --- THE BOUNDARY JUMPS (Ctrl + Shift + J/;) ---
^+j::Send {Home}     ; Ctrl + Shift + J = Jump to Home
^+;::Send {End}      ; Ctrl + Shift + ; = Jump to End

; --- THE BOUNDARY SELECTION (Ctrl + Shift + Alt + J/;) ---
^!+j::Send +{Home}   ; Ctrl + Shift + Alt + J = Select to Home
^!+;::Send +{End}    ; Ctrl + Shift + Alt + ; = Select to End

; --- THE WORD JUMP (Alt + I / O) ---
; Since you have J and ; for Home/End, use I and O to jump words!
!i::Send ^{Left}     ; Alt + I = Jump word left
!o::Send ^{Right}    ; Alt + O = Jump word right

#IfWinActive ; Reset context