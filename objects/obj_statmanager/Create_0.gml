if !file_exists("saves.ini")
{

    global.stats = {

    shoots_fired: 0,
    enemies_killed: 0,
    deaths: 0,
    distance_walked: 0,
    airtime: 0,
    rooms_beaten: 0

    }

}else{

    load_game()

}