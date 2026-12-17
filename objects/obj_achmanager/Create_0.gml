if !file_exists("saves.ini")
{

    global.achievements = {

    pet_pet: false,
    first_blood: false,
    untouchable: false,
    airborne: false,
    promaster2026: false

    }

}else{

    global.achievements = load_ach()

}
timer = 0