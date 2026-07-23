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


$3::
    if (!shortcutsEnabled)
    {
        SendInput, 3
        return
    }

    InputBox, repetitions, Shortcut 3, How many repetitions?
    if (ErrorLevel)
        return

    if (repetitions = "")
        repetitions := 2

    Loop, %repetitions%
    {
        MouseClick, left
        SendInput, {Enter}
        Sleep, 500
        SendInput, {Enter}
        Sleep, 500
        SendInput, {Enter}
        Sleep, 500
        SendInput, {Enter}
        Sleep, 500
        MouseClick, left
        Sleep, 500
        SendInput, {Enter}
        Sleep, 500
        SendInput, {Down}
        Sleep, 500
        SendInput, {Enter}
        Sleep, 500
        SendInput, {Enter}
        Sleep, 500
        SendInput, {Enter}
    }
return