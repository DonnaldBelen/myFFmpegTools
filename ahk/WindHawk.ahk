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

$F1::
    SendInput, {F1}
    Sleep, 30
    MouseClick, left

return