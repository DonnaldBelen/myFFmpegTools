; filepath: c:\Users\cs_co\Desktop\AutomaticSnap.ahk
;$F4::
;    SendInput, {F4}
;    Sleep, 300
;    SendInput, {F2}
;return

$F5::
    if (!shortcutsEnabled)
        return
    SendInput, {F5}
    Sleep, 200
    SendInput, {F6}
    Sleep, 200
    SendInput, {F7}
    Sleep, 200
    SendInput, {F5}
    Sleep, 200
    SendInput, {F5}
    Sleep, 200
    SendInput, {F5}
return

$s::
    if (!shortcutsEnabled)
    {
        SendInput, s
        return
    }
    SendInput, {F5}
    Sleep, 200
    SendInput, {F5}
    Sleep, 200
    SendInput, {F5}
    Sleep, 200
    SendInput, s
    SendInput, {F5}
    Sleep, 200
    SendInput, {F5}
    Sleep, 200
    SendInput, {F5}
return

!t::
    if (!shortcutsEnabled)
        return
    SendInput, r
    Sleep, 250
    SendInput, e
    Sleep, 250
    SendInput, r
return

; Master toggle for all shortcuts
shortcutsEnabled := true

!o::
    shortcutsEnabled := !shortcutsEnabled
    tooltipText := shortcutsEnabled ? "✓ Shortcuts ENABLED" : "✗ Shortcuts DISABLED"
    ToolTip, %tooltipText%
    SetTimer, RemoveToolTip, 2000
    return

RemoveToolTip:
    ToolTip
    return