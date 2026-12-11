/*
    File: fn_core_getAttackTimerText.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the text shown for an attacked position: the time left until it is lost, or VULNERABLE once that time has passed.

    Parameter(s):
        _endTime - Mission time at which the position will be lost [NUMBER, defaults to 0]

    Returns:
        Timer text [STRING]
*/

params [
    ["_endTime", 0, [0]]
];

private _remaining = ceil (_endTime - CBA_missionTime);

if (_remaining <= 0) exitWith {"VULNERABLE"};

[_remaining] call KPLIB_fnc_core_secondsToTimer
