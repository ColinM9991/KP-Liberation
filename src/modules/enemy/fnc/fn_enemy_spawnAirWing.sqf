/*
    File: fn_enemy_spawnAirWing.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends up to three planes from the nearest air spawn point to search and destroy around a
        position. The number of planes grows with the readiness.

    Parameter(s):
        _objective - Position to attack [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_objective", [], [[]]]
];

if (
    _objective isEqualTo []
    || {KPLIB_o_planes isEqualTo []}
    || {KPLIB_sectors_airSpawn isEqualTo []}
    || {!([] call KPLIB_fnc_core_isFlyingWeather)}
) exitWith {};

private _count = ((floor (linearConversion [40, 100, PGVAR(readiness, 0), 1, AIR_WING_MAX])) min AIR_WING_MAX) max 0;

if (_count < 1) exitWith {};

private _spawns = KPLIB_sectors_airSpawn apply {[(markerPos _x) distance _objective, _x]};
_spawns sort true;

private _origin = markerPos ((_spawns select 0) select 1);
private _class = selectRandom KPLIB_o_planes;
private _group = createGroup [KPLIB_side_enemy, true];

for "_plane" from 1 to _count do {
    private _vehicle = createVehicle [_class, _origin vectorAdd [500 - random 1000, 500 - random 1000, 200], [], 0, "FLY"];

    createVehicleCrew _vehicle;
    _vehicle flyInHeight (120 + random 180);
    [_vehicle] call KPLIB_fnc_core_addObjectInit;
    (crew _vehicle) joinSilent _group;
};

[_group] call KPLIB_fnc_core_resetWaypoints;
[_group, _objective, 500, ["MOVE", "MOVE", "MOVE"], ["FULL", "AWARE", "RED"]] call KPLIB_fnc_core_addWaypoints;
[_group, _objective, 500, ["SAD", "SAD", "SAD", "SAD", "SAD", "SAD", "CYCLE"]] call KPLIB_fnc_core_addWaypoints;
_group setCurrentWaypoint [_group, 2];

[_group] call KPLIB_fnc_core_offloadGroup;
