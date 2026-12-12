/*
    File: fn_intel_startFobHunt.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the FOB hunt mission: builds an enemy FOB from a template at a spawn point far from
        the players and mans it. The mission is won once every objective in it is destroyed.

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

([] call (compile preprocessFileLineNumbers (selectRandom ([] call KPLIB_fnc_intel_getFobTemplates)))) params [
    "_objectSpecs", "_objectiveSpecs", "_defenderSpecs", "_corners"
];

[_center, FOB_HUNT_CLEARANCE] call KPLIB_fnc_core_clearTerrain;

private _place = {
    params ["_class", "_offset", "_direction"];

    private _position = [(_center select 0) + (_offset select 0), (_center select 1) + (_offset select 1), 0];
    private _object = _class createVehicle _position;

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

{
    _x params ["_class", "_offset", "_direction"];

    private _position = [(_center select 0) + (_offset select 0), (_center select 1) + (_offset select 1), _offset select 2];
    private _defender = [_class, _position, _defenders, "PRIVATE", 0.5] call KPLIB_fnc_core_createManagedUnit;

    _defender setDir _direction;
    _defender setPos _position;
    [_defender] call KPLIB_fnc_enemy_addDefender;
} forEach ((_defenderSpecs call BIS_fnc_arrayShuffle) select [0, _amount]);

private _route = _corners apply {[(_center select 0) + (_x select 0), (_center select 1) + (_x select 1), 0]};
private _sentries = createGroup [KPLIB_side_enemy, true];

for "_sentry" from 1 to (ceil ((FOB_HUNT_SENTRIES_MIN + floor (random FOB_HUNT_SENTRIES_RANDOM)) * (sqrt KPLIB_param_unitcap))) do {
    [KPLIB_o_sentry, _route select 0, _sentries, "PRIVATE", 0.5] call KPLIB_fnc_core_createManagedUnit;
};

[_sentries] call KPLIB_fnc_core_resetWaypoints;

{
    [_sentries, _x, -1, ["MOVE"], ["LIMITED", "SAFE", "NO CHANGE", 5]] call KPLIB_fnc_core_addWaypoints;
} forEach _route;

[_sentries, _route select 0, -1, ["CYCLE"]] call KPLIB_fnc_core_addWaypoints;

[_center, "lib_intel_fob"] call KPLIB_fnc_intel_markMission;

true
