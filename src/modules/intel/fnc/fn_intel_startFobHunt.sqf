/*
    File: fn_intel_startFobHunt.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the FOB hunt mission.

    Parameter(s):
        _spawn - Spawn point marker to build at [STRING, defaults to ""]

    Returns:
        Mission was set up [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_spawn", "", [""]]
];

private _center = markerPos _spawn;

[_spawn, _center] call KPLIB_fnc_enemy_reserveSpawnPoint;

([] call (compileScript [selectRandom ([] call KPLIB_fnc_intel_getFobTemplates)])) params [
    "_objectSpecs", "_objectiveSpecs", "_defenderSpecs", "_corners"
];

[_center, FOB_HUNT_CLEARANCE] call KPLIB_fnc_core_clearTerrain;

private _place = {
    params ["_class", "_offset", "_direction"];

    private _position = [(_center select 0) + (_offset select 0), (_center select 1) + (_offset select 1), 0];
    private _object = createVehicle [_class, _position, [], 0, "CAN_COLLIDE"];

    _object allowDamage false;
    _object setDir _direction;
    _object setPos _position;
    _object setVectorUp [0, 0, 1];

    _object
};

private _objects = _objectSpecs apply {_x call _place};
private _objectives = _objectiveSpecs apply {_x call _place};

{
    _x lock 2;
    _x addEventHandler ["Killed", {
        [] call KPLIB_fnc_intel_checkFobHunt;
    }];
} forEach _objectives;

SVAR(missionObjects, _objectives);

[{
    {
        _x setDamage 0;
        _x allowDamage true;
    } forEach _this;
}, _objects + _objectives, FOB_HUNT_PROTECTION_TIME] call CBA_fnc_waitAndExecute;

private _defenders = createGroup [KPLIB_side_enemy, true];
private _amount = ((FOB_HUNT_DEFENDERS * (sqrt KPLIB_param_unitcap)) min FOB_HUNT_DEFENDERS) min (count _defenderSpecs);

private _directions = [];
private _defenderUnits = ((_defenderSpecs call BIS_fnc_arrayShuffle) select [0, _amount]) apply {
    _x params ["_class", "_offset", "_direction"];

    _directions pushBack _direction;

    [_class, [(_center select 0) + (_offset select 0), (_center select 1) + (_offset select 1), _offset select 2], "PRIVATE", 0.5]
};

[_defenders, _defenderUnits, {
    params ["_defender", "_arguments", "_index"];
    _arguments params ["_defenderUnits", "_directions"];

    _defender setDir (_directions select _index);
    _defender setPos ((_defenderUnits select _index) select 1);
    [_defender] call KPLIB_fnc_enemy_addDefender;
}, {}, [_defenderUnits, _directions]] call KPLIB_fnc_core_spawnUnits;

private _route = _corners apply {[(_center select 0) + (_x select 0), (_center select 1) + (_x select 1), 0]};
private _sentries = createGroup [KPLIB_side_enemy, true];
private _sentryUnits = [];
_sentryUnits resize [ceil ((FOB_HUNT_SENTRIES_MIN + floor (random FOB_HUNT_SENTRIES_RANDOM)) * (sqrt KPLIB_param_unitcap)), [KPLIB_o_sentry, _route select 0, "PRIVATE", 0.5]];

[_sentries, _sentryUnits, {}, {
    params ["_sentries", "_route"];

    [_sentries] call KPLIB_fnc_core_resetWaypoints;

    {
        [_sentries, _x, -1, ["MOVE"], ["LIMITED", "SAFE", "NO CHANGE", 5]] call KPLIB_fnc_core_addWaypoints;
    } forEach _route;

    [_sentries, _route select 0, -1, ["CYCLE"]] call KPLIB_fnc_core_addWaypoints;
    [_sentries] call KPLIB_fnc_core_offloadGroup;
}, _route] call KPLIB_fnc_core_spawnUnits;

[MISSION_FOB_HUNT, _center, "lib_intel_fob"] call KPLIB_fnc_intel_markMission;

true
