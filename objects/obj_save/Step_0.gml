if room != rmmenu 
{
	ini_open("save.ini")
	ini_write_string("save", "rm", room_get_name(room) )
	ini_close()
}