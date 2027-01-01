; Mac-style shortcuts: Left Alt acts as Cmd.
; Started at login by a shortcut to this file in the Startup folder (shell:startup).
#Requires AutoHotkey v2.0
#SingleInstance Force

GroupAdd "Terminals", "ahk_exe WindowsTerminal.exe"
GroupAdd "Terminals", "ahk_exe wezterm-gui.exe"

; Terminals: Ctrl+Shift+C/V, so copying never sends Ctrl+C (interrupt)
#HotIf WinActive("ahk_group Terminals")
<!c::Send "^+c"
<!v::Send "^+v"

; WezTerm has no default select-all shortcut
#HotIf WinActive("ahk_exe WindowsTerminal.exe")
<!a::Send "^+a"

; Everywhere else
#HotIf !WinActive("ahk_group Terminals")
<!c::Send "^c"
<!v::Send "^v"
<!x::Send "^x"
<!a::Send "^a"
<!z::Send "^z"
<!+z::Send "^y"      ; redo
<!s::Send "^s"
<!f::Send "^f"
<!t::Send "^t"
<!w::Send "^w"
<!n::Send "^n"
<!q::Send "!{F4}"    ; quit
<!Left::Send "{Home}"
<!Right::Send "{End}"
#HotIf
