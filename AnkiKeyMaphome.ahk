

#SingleInstance Force

	$Numpad0::{
		if WinActive('ahk_exe anki.exe')
			{Click 550,550
			Send "j"
			}else{
			Send "0"
			}
		}
