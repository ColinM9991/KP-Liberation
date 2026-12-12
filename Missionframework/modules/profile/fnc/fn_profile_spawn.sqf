/*
    File: fn_profile_spawn.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Turns a virtual profile into a group with the spawn code of its type.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];


private _definition = GVAR(types) get (_profile getVariable ["type", ""]);
private _group = [_profile] call (_definition get "spawn");

_profile setVariable ["group", _group];
