/*
    File: fn_profile_despawn.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Turns a spawned profile back into data with the despawn code of its type. The profile is removed
        when the code reports that nothing is left of the group.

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
private _group = _profile getVariable ["group", grpNull];
private _isLeft = [_profile, _group] call (_definition get "despawn");

_profile setVariable ["group", grpNull];
_profile setVariable ["movedAt", CBA_missionTime];

if (!_isLeft) then {
    [_profile] call KPLIB_fnc_profile_remove;
};
