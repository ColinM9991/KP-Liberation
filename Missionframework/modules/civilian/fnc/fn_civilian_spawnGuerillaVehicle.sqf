/*
    File: fn_civilian_spawnGuerillaVehicle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends a crewed guerilla vehicle into the fight for a sector.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]
        _position - Position to spawn at [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Crew group [GROUP]
*/

params [
    ["_sector", "", [""]],
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

private _center = markerPos _sector;
private _vehicle = createVehicle [selectRandom KPLIB_r_vehicles, _position, [], 0, "NONE"];

_vehicle allowCrewInImmobile (random 100 < KPLIB_param_allowEnemiesInImmobile);

private _group = [_position, 2] call KPLIB_fnc_civilian_spawnGuerillaGroup;

(units _group) params ["_driver", "_gunner"];

_driver moveInDriver _vehicle;
_gunner moveInGunner _vehicle;

[_group, _center, 100, ["MOVE"], ["LIMITED", "AWARE", "YELLOW", 30]] call KPLIB_fnc_core_addWaypoints;
[_group, _center, 300, ["SAD", "SAD", "SAD", "CYCLE"], ["LIMITED"]] call KPLIB_fnc_core_addWaypoints;

_group
