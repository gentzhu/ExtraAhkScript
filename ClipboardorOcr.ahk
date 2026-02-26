clipboardorocr(wintitle){
A_Clipboard := "" ;
;MsgBox  A_Clipboard,,"T1"
ControlSend "{ctrldown}c{ctrlup}",,wintitle
clipWait(3,1)
if A_Clipboard=""{
    Send "{Blind}+P" ;OCR
    ClipWait (10)
    MsgBox  A_Clipboard,,"T1"
}
else
{   MsgBox  A_Clipboard,,"T1"
}
}