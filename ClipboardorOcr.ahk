clipboardorocr(){
A_Clipboard := "" ;
Send "^c"
clipWait(2)
if !A_Clipboard{
    Send "+P" ;OCR
    ClipWait (10)
    MsgBox  A_Clipboard,,"T1"
}
else
{   MsgBox  A_Clipboard,,"T1"
}
}