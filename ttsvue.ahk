#SingleInstance Force
#Requires AutoHotkey v2.0
#Include ".\clipboardorocr.ahk"
#Include <FindText>
CoordMode "Mouse","Window"
SetTitleMatchMode 2
start:="|<>*163$85.0000E3010A0kA07zzs8101U40M400A30A1U0U20A7y061U60V3zjy663030kDsUUM1UDm301UM14k890U1W300kA0WTy4UE0nzy0M60lw16FzwMlX0A30MU0m880AMlXzzz8k094407gMk30k4M01zq076AM1UM38zw13zZX6A0kA0wE60U0knzz0E60C830K0kM1U0830741VwEkA1k0A1U6m0n4CM61Y0A0k2B0M21s31V0Q0M20zw10Q1X0MM0A20E60U33a0300000000E0k0008"
+a::{
rawwintitle:= WinGetTitle("A")
A_Clipboard:=""
Send "+p"
ClipWait 10
msgbox "script" A_Clipboard,,"T1"
If  not WinExist("ahk_exe tts-vue.exe")
    { ;MsgBox "vue is not running",,"T1"
    Run "D:\ttsvue\tts-vue\tts-vue.exe"
    WinWaitActive("ahk_exe tts-vue.exe")
}
else {
    ;MsgBox "vue is running",,"T1"
    WinActivate("ahk_exe tts-vue.exe")
    WinWaitActive("ahk_exe tts-vue.exe")
    Click 455, 549
    Send "^{a}"
    Sleep 100
    Send "{Blind}^{delete}"
    Sleep 100
}
SetCapsLockState "AlwaysOff"
SendInput A_Clipboard
SetCapsLockState 0
startOK:=FindText(&startX:="wait", &startY:=-1, 0,0,0,0,0,0,start)  ; 等待3秒等图像出现
MsgBox "find start success!",,"T1"
clickreturn(startX,startY)
WinMove 0,0, A_ScreenWidth/2, A_ScreenHeight-30,"ahk_exe tts-vue.exe"
WinMove A_ScreenWidth/2,0, A_ScreenWidth/2, A_ScreenHeight-30,rawwintitle
WinActivate rawwintitle
}

#hotif WinActive("ahk_exe tts-vue.exe")
~WheelUp::
    {MouseGetPos &xpos,&ypos
    if (5<xpos && xpos<400)
        {   ;MsgBox "x在范围内"
            ControlSend "{Left}",,"ahk_exe tts-vue.exe"
        }
    else
        { ; MsgBox "x不在范围内"
            Send "{WheelUp}"
        }
    }

~WheelDown::{
    MouseGetPos &xpos,&ypos
    if (5<xpos && xpos<400){
        ControlSend "{Right}",,"ahk_exe tts-vue.exe"
        }
    else
        {Send "{WheelDown}"
        }
    }
MButton::{
    play:="|<>*121$14.00A03k0y0Ds3z0zwDzXzyzzjzXzkzkDs3s0w0A0000U"
    pause:="|<>**50$16.z3zwDwknn3DAAwknn3DAAwknn3DAAwknn3DAAwknn3DwDzkzU"
    loop 12
    {
    playOK:=FindText(&playX:="wait", &playY:=0.25, 0,0,0,0,0,0,play)  ; 等待3秒等图像出现
    if playOK
        {clickreturn(playX-40,playY)
        break
        }
    else
        {pauseOK:=FindText(&pauseX:="wait", &pauseY:=0.25, 0,0,0,0,0,0,pause)  ; 等待3秒等图像出现
        if pauseOK
        {clickreturn(pauseX,pauseY)
        break
        }
    }
}
}
clickreturn(xaim,yaim){
    MouseGetPos &xnow,&ynow
    mouseclick "left",xaim,yaim,,0
    MouseMove xnow,ynow
}
#HotIf
