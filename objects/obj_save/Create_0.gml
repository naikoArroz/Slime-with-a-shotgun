
if file_exists("save.ini")
{
	ini_open("save.ini")
	var _svdr = ini_read_string("save", "rm", "rm")
	global.savedroom = rm
	ini_close()
}else{
	ini_open("save.ini")
	ini_write_real("save", "rm", "rm")
	ini_close()
	var _svdr = ini_read_string("save", "rm", "rm")
	global.savedroom = rm
}