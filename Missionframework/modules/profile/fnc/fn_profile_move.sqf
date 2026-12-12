/*
    File: fn_profile_move.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Moves a virtual profile along its route by its speed and the time since it last moved. The move is
        a straight step towards the next position of the route, with no path finding.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

params [
    ["_profile", locationNull, [locationNull]]
];


if !([_profile] call KPLIB_fnc_profile_exists) exitWith {};

private _elapsed = CBA_missionTime - (_profile getVariable ["movedAt", CBA_missionTime]);
private _route = _profile getVariable ["route", []];

_profile setVariable ["movedAt", CBA_missionTime];

if (_route isEqualTo []) exitWith {};

private _index = (_profile getVariable ["routeIndex", 0]) min (count _route - 1);
private _position = _profile getVariable ["position", [0, 0, 0]];
private _target = _route select _index;
private _step = (_profile getVariable ["speed", 0]) * _elapsed;

if (_step >= (_position distance2D _target)) exitWith {
    _profile setVariable ["position", [_target select 0, _target select 1, 0]];
    _profile setVariable ["routeIndex", (_index + 1) mod (count _route)];
};

private _direction = _position getDir _target;

_profile setVariable ["position", _position vectorAdd [_step * sin _direction, _step * cos _direction, 0]];
