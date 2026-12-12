/*
    File: fn_profile_spawn.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Turns a virtual profile into one or more groups with the spawn code of its type.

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
private _result = [_profile] call (_definition get "spawn");
private _groups = if (_result isEqualType []) then [{_result}, {[_result]}];

_profile setVariable ["groups", _groups];
_profile setVariable ["group", _groups param [0, grpNull]];
_profile setVariable ["isReal", true];
_profile setVariable ["spawnedAt", CBA_missionTime];
