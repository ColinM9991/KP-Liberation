/*
    File: fn_profile_remove.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes a profile. A spawned group is despawned first. The profile itself is deleted once the state
        machine has finished its current pass, so the pass never meets a deleted profile.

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

private _group = _profile getVariable ["group", grpNull];

_profile setVariable ["removed", true];
_profile setVariable ["group", grpNull];

if (!isNull _group) then {
    private _definition = GVAR(types) get (_profile getVariable ["type", ""]);

    [_profile, _group] call (_definition get "despawn");
};

GVAR(profiles) deleteAt (GVAR(profiles) find _profile);
GVAR(removed) pushBack _profile;
