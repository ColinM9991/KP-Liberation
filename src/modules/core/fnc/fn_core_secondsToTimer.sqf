/*
    File: fn_core_secondsToTimer.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Converts an amount of seconds to an MM:SS string.

    Parameter(s):
        _amount - Seconds to convert [NUMBER, defaults to 0]

    Returns:
        Timer text [STRING]
*/

params [
    ["_amount", 0, [0]]
];

if (_amount isEqualTo 0) exitWith {"00:00"};

private _pad = {
    if (_this < 10) then [{format ["0%1", _this]}, {str _this}]
};

format ["%1:%2", floor (_amount / 60) call _pad, (_amount % 60) call _pad]
