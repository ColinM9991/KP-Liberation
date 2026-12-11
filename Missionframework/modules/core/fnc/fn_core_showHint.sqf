/*
    File: fn_core_showHint.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows a hint and clears it again after a while.

    Parameter(s):
        _text - Text to show [STRING, defaults to ""]
        _duration - Seconds until the hint is cleared [NUMBER, defaults to HINT_DURATION]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_text", "", [""]],
    ["_duration", HINT_DURATION, [0]]
];

hint _text;

[{hintSilent "";}, [], _duration] call CBA_fnc_waitAndExecute;
