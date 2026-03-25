#Requires AutoHotkey v2.0
#SingleInstance Force

; ---------------------------------------------------------
; 1. INITIALIZE STATES & UI 
; ---------------------------------------------------------
global PersistentNav := false   ; Toggle for permanent NavMode
global NavMode := false         ; Current state (Active/Inactive)
global r_shift_tapped := false  ; Handshake tracker
global ScriptPaused := false    ; Master pause tracker
global CurrentFocus := "STARTUP"

; Tether the GUI to the Taskbar (prevents taskbar button and stays in Z-order)
global Tray := WinExist("ahk_class Shell_TrayWnd")
MyGui := Gui("-Caption +ToolWindow +AlwaysOnTop -SysMenu +Owner" Tray)
MyGui.BackColor := "0F0F0F" 
MyGui.SetFont("s9 cWhite w600", "Segoe UI")
StatusText := MyGui.Add("Text", "Center w180", "INSERT")
WinSetTransparent(210, MyGui)

; --- THE FOCUS HOOK ---
; This updates the GUI label whenever you click a new window
hHook := DllCall("SetWinEventHook"
    , "UInt", 0x0003, "UInt", 0x0003
    , "Ptr", 0, "Ptr", CallbackCreate(OnWindowChange)
    , "UInt", 0, "UInt", 0, "UInt", 0)

OnWindowChange(*) {
    global CurrentFocus
    try {
        processName := WinGetProcessName("A")
        CurrentFocus := StrUpper(StrReplace(processName, ".exe", ""))
        UpdateGUI()
    }
}

UpdateGUI() {
    global NavMode, PersistentNav, MyGui, StatusText, ScriptPaused, CurrentFocus
    if (ScriptPaused) {
        MyGui.Hide()
        return
    }

    ; POSITIONING: Center vertically on the taskbar, 4/5ths across the screen
    MonitorGet(0, &ML, &MT, &MR, &MB)
    MonitorGetWorkArea(0, &WL, &WT, &WR, &WB)
    TaskbarCenterY := WB + ((MB - WB) / 2)
    posX := (3 / 4) * MR 
    posY := TaskbarCenterY - 15 
    
    MyGui.Show("x" . posX . " y" . posY . " NoActivate")
    
    ; Logic for the GUI Label text
    modeStr := NavMode ? (PersistentNav ? "NAV LOCK" : "NAV TEMP") : (PersistentNav ? "INS TEMP" : "INSERT")
    StatusText.Value := modeStr . " | " . CurrentFocus

    ; COLOR THEMES: Midnight Blue for Nav, Obsidian for Insert
    MyGui.BackColor := NavMode ? "21252B" : "0F0F0F" 
}

UpdateGUI()

; ---------------------------------------------------------
; 2. MASTER EXEMPTIONS (Global overrides)
; ---------------------------------------------------------
#SuspendExempt
Pause:: {
    Suspend(-1) ; Master Kill-Switch
    global ScriptPaused := !ScriptPaused
    if (ScriptPaused) {
        MyGui.Hide()
    } else {
        Reload()
    }
}
CapsLock::Backspace ; Remap CapsLock to a reachable Backspace
#SuspendExempt False

; ---------------------------------------------------------
; 3. THE MODAL TRIGGER (Spacebar Logic)
; ---------------------------------------------------------
$*Space:: {
    global PersistentNav, NavMode
    if(!NavMode)
        Send("{Blind}{Space}") ; Type space normally if not in NavMode
    
    ; Hold Space for 150ms to enter Temporary NavMode
    if !KeyWait("Space", "T0.15") {
        NavMode := !PersistentNav 
        UpdateGUI()
        KeyWait("Space")
    }
}

$*Space Up:: {
    global NavMode, PersistentNav
    NavMode := PersistentNav ; Revert to persistent state on release
    UpdateGUI()
}

; ---------------------------------------------------------
; 4. THE HANDSHAKE (R-Shift -> L-Shift to Lock NavMode)
; ---------------------------------------------------------
~RShift Up:: {
    global r_shift_tapped := true
    SetTimer(() => (r_shift_tapped := false), -500) ; 500ms window to tap L-Shift
}

~LShift Up:: {
    global r_shift_tapped, PersistentNav, NavMode
    if (r_shift_tapped) {
        PersistentNav := !PersistentNav
        NavMode := PersistentNav
        UpdateGUI()
        r_shift_tapped := false
    }
}

; ---------------------------------------------------------
; 5. NAVIGATION MAPPINGS (Active ONLY in NavMode)
; ---------------------------------------------------------
#HotIf NavMode
    ; --- BROWSER / IDE TABS ---
    1::!1 ; Switch to Tab 1
    2::!2 ; Switch to Tab 2
    3::!3 ; ...
    4::!4
    5::!5
    6::!6
    7::!7
    8::!8
    9::!9
    0::!0

    ; ---MOVING---
    i::Up
    j::Left
    l::Right
    ,::Down
    y::PgUp ; Jump half-page up
    n::PgDn ; Jump half-page down
    h::Home ; Jump to start of line
    SC027::End ; Jump to end of line (Semicolon key)

    ; --- CHORDS & TOOLS ---
    k::^+p ; VS Code Command Palette
    u::^z  ; Undo
    r::^y  ; Redo
    g::^g  ; Go to line
    s::^k           ; IDE Chord trigger (usually Ctrl+K)

    ; --- EDITING ---
    ^s::Send "^s"   ; Allow saving while in NavMode
    f::^f           ; Find
    x::^x           ; Cut
    c::^c           ; Copy
    v::^v           ; Paste
    o::^Delete      ; Delete word FORWARD
    e::^Backspace   ; Delete word BACKWARD
	
	; --- SELECTNG ---
    d::^d           ; Select next occurrence
    a::^a           ; Select All
	
	;---STYLING--- 
    [::^[           ; Outdent (Shift block left)
    ]::^]           ; Indent (Shift block right)
    /::^/           ; Toggle Comment
	
	
    ; --- ESCAPE & EXIT ---
    q::Esc          ; Easy reach Escape
    w::             ; Emergency Exit NavMode
    Esc:: {
        global NavMode := false
        global PersistentNav := false
        UpdateGUI()
    }
#HotIf