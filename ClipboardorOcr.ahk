clipboardorocr(){
A_Clipboard := "" ;
Send "^c"
if !ClipWait(0.5){
    Send "+P"
}
if (A_Clipboard = "")
{   MsgBox  "The attempt to copy text onto the clipboard failed.",,"T3"
}
else
{   MsgBox  A_Clipboard,,"T1"
}
}