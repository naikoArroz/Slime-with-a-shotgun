function save_game(_save) {

	ini_open("saves.ini")
		var _stringify = json_stringify(_save)
		ini_write_string("save", "save", _stringify)
	ini_close()
}

function load_game() {

	ini_open("saves.ini")
		var _read = ini_read_string("save", "save", "")
		var _save = json_parse(_read)
	ini_close()
	return _save
}