
#Requires AutoHotkey v2.0
;MonitorCount := MonitorGetCount()
;If (MonitorCount=2)
    VirtualScreenWidth:=SysGet(78)-5


CoordMode "Mouse","Screen"
WheelUp::{
	MouseGetPos &xpos,&ypos
	if (xpos>VirtualScreenWidth){
		Send "{Volume_Up}"
	}
    if (xpos < 5){
        Send "{Left 2}"
	}
    else {
        Send "{WheelUp}"
    }
}
WheelDown::{
	MouseGetPos &xpos,&ypos
	if (xpos>VirtualScreenWidth){
        Send "{Volume_Down}"
			}
    if (xpos < 5){
        Send "{Right 2}"
	}
    else {
        Send "{WheelDown}"
    }
}