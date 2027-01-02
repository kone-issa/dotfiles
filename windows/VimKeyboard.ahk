#Requires AutoHotkey v2.0
#SingleInstance Force

; ============================================
; CapsLock : maintenu = Ctrl gauche / tapé = Esc
; Shift + CapsLock = vrai Caps Lock
; ============================================

capsDownTime := 0

*CapsLock::
{
    global capsDownTime
    if (capsDownTime)
        return
    capsDownTime := A_TickCount
    Send "{Blind}{LCtrl Down}"
}

*CapsLock up::
{
    global capsDownTime
    Send "{Blind}{LCtrl Up}"
    if (A_PriorKey = "CapsLock" && A_TickCount - capsDownTime < 200)
        Send "{Esc}"
    capsDownTime := 0
}

+CapsLock::
{
    SetCapsLockState !GetKeyState("CapsLock", "T")
}

; ============================================
; Enter : maintenu = Ctrl droit / tapé = Enter
; Shift+Enter et Ctrl+Enter restent normaux
; ============================================

enterDownTime := 0
enterAsCtrl := false

*Enter::
{
    global enterDownTime, enterAsCtrl
    if (enterDownTime)
        return
    enterDownTime := A_TickCount

    ; Si Shift, Ctrl ou Alt est déjà enfoncé,
    ; on laisse Enter se comporter normalement
    if (GetKeyState("Shift", "P") || GetKeyState("Ctrl", "P") || GetKeyState("Alt", "P"))
    {
        enterAsCtrl := false
        Send "{Blind}{Enter Down}"
        return
    }

    enterAsCtrl := true
    Send "{Blind}{RCtrl Down}"
}

*Enter up::
{
    global enterDownTime, enterAsCtrl

    if (!enterAsCtrl)
    {
        Send "{Blind}{Enter Up}"
        enterDownTime := 0
        return
    }

    Send "{Blind}{RCtrl Up}"
    if (A_PriorKey = "Enter" && A_TickCount - enterDownTime < 200)
        Send "{Enter}"
    enterDownTime := 0
    enterAsCtrl := false
}

; ============================================
; Alt gauche + hjkl = fleches
; Alt gauche + u / i = Home / End
; Alt gauche + n / m = PageUp / PageDown
; ============================================

; ============================================
; Alt gauche + hjkl = fleches
; Shift et Ctrl passent, Alt non
; ============================================

ArrowKey(key)
{
    mods := ""
    if GetKeyState("Ctrl", "P")
        mods .= "^"
    if GetKeyState("Shift", "P")
        mods .= "+"
    Send mods "{" key "}"
}

LAlt & h::ArrowKey("Left")
LAlt & j::ArrowKey("Down")
LAlt & k::ArrowKey("Up")
LAlt & l::ArrowKey("Right")
LAlt & u::ArrowKey("Home")
LAlt & i::ArrowKey("End")
LAlt & n::ArrowKey("PgUp")
LAlt & m::ArrowKey("PgDn")
