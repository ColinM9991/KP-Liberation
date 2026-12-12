/*
    File: fn_enemy_spawnGarrisonVehicle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns one crewed garrison vehicle at a sector and sends it on its defence waypoints.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]
        _class - Class of the vehicle [STRING, defaults to ""]
        _units - List the vehicle and its crew are added to [ARRAY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_sector", "", [""]],
    ["_class", "", [""]],
    ["_units", [], [[]]]
];

private _position = markerPos _sector;
private _vehicle = [_position, _class] call KPLIB_fnc_enemy_spawnVehicle;

if (isNull _vehicle) exitWith {};

[group (effectiveCommander _vehicle), _position] call KPLIB_fnc_enemy_addDefenceWaypoints;

_units pushBack _vehicle;
_units append (crew _vehicle);
