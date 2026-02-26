GroupAdd "AllWindows"
#HotIf MouseIsOver("ahk_class Shell_TrayWnd")
WheelUp::GroupActivate "AllWindows", "R"

MouseIsOver(WinTitle) {
    MouseGetPos ,, &Win
    return WinExist(WinTitle " ahk_id " Win)
}