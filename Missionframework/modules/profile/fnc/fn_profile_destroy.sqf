/*
    File: fn_profile_destroy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes a profile that was wiped out and tells its type.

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

private _definition = GVAR(types) get (_profile getVariable ["type", ""]);

[_profile] call (_definition getOrDefault ["destroyed", {}]);
[_profile] call KPLIB_fnc_profile_remove;
