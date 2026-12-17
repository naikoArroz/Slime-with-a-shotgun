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

function save_ach(_ach) {

	ini_open("saves.ini")
		var _stringify = json_stringify(_ach)
		ini_write_string("save", "ach", _stringify)
	ini_close()

}

function load_ach() {

	ini_open("saves.ini")
		var _read = ini_read_string("save", "ach", "")
		var _ach = json_parse(_read)
	ini_close()
	return _ach

}

function save_stats(_stat) {

	ini_open("saves.ini")
		var _stringify = json_stringify(_stat)
		ini_write_string("save", "stats", _stringify)
	ini_close()

}

function delete_save() {

	ini_open("saves.ini")
		ini_section_delete("save")
	ini_close()

}