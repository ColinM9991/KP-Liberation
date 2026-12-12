/*
    File: fn_profile_isDestroyed.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether nothing is left of a spawned profile.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        The profile is wiped out [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

if ([_profile] call KPLIB_fnc_profile_isSpawning) exitWith {false};

private _definition = GVAR(types) get (_profile getVariable ["type", ""]);
private _groups = _profile getVariable ["groups", []];

if ("isAlive" in _definition) exitWith {
    !([_profile, _groups] call (_definition get "isAlive"))
};

(_groups findIf {((units _x) findIf {alive _x}) > -1}) isEqualTo -1
