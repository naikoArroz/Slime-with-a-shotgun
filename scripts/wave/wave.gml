/// @function wave(from, to, duration, offset)
/// @param {real} from 
/// @param {real} to 
/// @param {real} duration 
/// @param {real} offset 

function wave(_from, _to, _duration, _offset = 0) {
    var _wave = (_to - _from) * 0.5;
    return _from + _wave + sin((((current_time * 0.001) + _duration * _offset) / _duration) * (pi * 2)) * _wave;
}
// disclaimer: i got this script from internet a long time ago, i dont remember where, i think it was in some forum