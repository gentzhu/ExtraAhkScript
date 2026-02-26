

#SingleInstance Force

	`::{
		if WinActive('ahk_exe anki.exe')
			{Click 490,350
			Send "j"
			}else{
			Send "``"
			}
		}

	1::{
		if WinActive('ahk_exe anki.exe')
			{Send "{Space}"
			}else{
			Send "1"
			}
		}