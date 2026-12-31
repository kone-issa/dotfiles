#Requires AutoHotkey v2.0
#SingleInstance Force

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