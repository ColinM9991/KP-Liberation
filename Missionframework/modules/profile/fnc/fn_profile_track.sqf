/*
    File: fn_profile_track.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Keeps the position of a spawned profile at the leader of its group.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

params [
    ["_profile", locationNull, [locationNull]]
];


private _leader = leader (_profile getVariable ["group", grpNull]);

if (isNull _leader) exitWith {};

private _position = getPosATL _leader;

_profile setVariable ["position", [_position select 0, _position select 1, 0]];
