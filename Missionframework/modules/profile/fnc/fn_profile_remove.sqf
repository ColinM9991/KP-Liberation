/*
    File: fn_profile_remove.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes a profile.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

if !([_profile] call KPLIB_fnc_profile_exists) exitWith {};

_profile setVariable ["removed", true];

if (_profile getVariable ["isReal", false]) then {
    private _definition = GVAR(types) get (_profile getVariable ["type", ""]);

    [_profile, _profile getVariable ["group", grpNull]] call (_definition get "despawn");
};

_profile setVariable ["group", grpNull];
_profile setVariable ["groups", []];
_profile setVariable ["isReal", false];

GVAR(profiles) deleteAt (GVAR(profiles) find _profile);
GVAR(removed) pushBack _profile;
