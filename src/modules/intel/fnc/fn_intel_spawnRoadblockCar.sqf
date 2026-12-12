/*
    File: fn_intel_spawnRoadblockCar.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends a civilian car down the road to the checkpoint of roadblock duty.

    Parameter(s):
        _roadblock - State of roadblock duty [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_roadblock", createHashMap, [createHashMap]]
];

private _checkpoint = _roadblock get "position";
private _roads = (_checkpoint nearRoads ROADBLOCK_CAR_DISTANCE) select {(_x distance2D _checkpoint) > ROADBLOCK_CAR_DISTANCE * 0.75};

if (_roads isEqualTo [] || {KPLIB_c_vehicles isEqualTo []} || {KPLIB_c_units isEqualTo []}) exitWith {};

private _start = getPosATL (selectRandom _roads);

if (([_start, ROADBLOCK_CAR_DISTANCE * 0.5] call KPLIB_fnc_core_getNearbyPlayers) isNotEqualTo []) exitWith {};

private _car = createVehicle [selectRandom KPLIB_c_vehicles, _start, [], 0, "NONE"];
private _group = createGroup [KPLIB_side_civilian, true];
private _driver = [selectRandom KPLIB_c_units, _start, _group] call KPLIB_fnc_core_createManagedUnit;

_car setDir (_start getDir _checkpoint);
_driver moveInDriver _car;
_group setBehaviour "CARELESS";
_car setVariable ["KPLIB_intel_cargo", selectRandom ROADBLOCK_CARGO];
_car setVariable ["KPLIB_intel_beyond", _checkpoint getPos [ROADBLOCK_LEAVE_RANGE, _start getDir _checkpoint]];

[_group, _checkpoint, 0, ["MOVE"], ["LIMITED", "CARELESS", "BLUE", 5]] call KPLIB_fnc_core_addWaypoints;

(_roadblock get "cars") pushBack [_car, "approaching", CBA_missionTime];
