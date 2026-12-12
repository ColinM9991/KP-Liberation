/*
    File: fn_profile_track.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Keeps the position of a spawned profile at the leader of its first living group.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

params [
    ["_profile", locationNull, [locationNull]]
];

private _groups = _profile getVariable ["groups", []];
private _index = _groups findIf {((units _x) findIf {alive _x}) > -1};

if (_index isEqualTo -1) exitWith {};

private _group = _groups select _index;
private _position = getPosATL (leader _group);

_profile setVariable ["group", _group];
_profile setVariable ["position", [_position select 0, _position select 1, 0]];
