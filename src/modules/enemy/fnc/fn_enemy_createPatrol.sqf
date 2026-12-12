/*
    File: fn_enemy_createPatrol.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives a slot its patrol: one restored from the save, or a new profile near an enemy spawn point away from the players.

    Parameter(s):
        _patrol - Patrol slot [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_patrol", locationNull, [locationNull]]
];

private _orphans = GVAR(orphanPatrols) select {[_x] call KPLIB_fnc_profile_exists};

if (_orphans isNotEqualTo []) exitWith {
    private _orphan = _orphans deleteAt 0;
    private _job = [_orphan] call KPLIB_fnc_enemy_getPatrolJob;

    if ((_job select 0) isEqualTo "patrol") then {
        _job set [1, [_orphan, "position", [0, 0, 0]] call KPLIB_fnc_profile_get];
    };

    _job set [2, -1];
    _job set [3, CBA_missionTime];
    [_orphan, _job] call KPLIB_fnc_enemy_assignPatrolJob;

    _patrol setVariable ["profile", _orphan];
    _patrol setVariable ["startedAt", CBA_missionTime];
    SVAR(orphanPatrols, _orphans);
};

private _marker = [PATROL_SPAWN_MIN_DISTANCE, PATROL_SPAWN_MAX_DISTANCE, true] call KPLIB_fnc_enemy_getSpawnPoint;

if (_marker isEqualTo "") exitWith {
    _patrol setVariable ["profile", locationNull];
    _patrol setVariable ["readyAt", CBA_missionTime + PATROL_RETRY_MIN + random PATROL_RETRY_RANDOM];
};

private _position = (markerPos _marker) vectorAdd [
    (random (2 * PATROL_SPAWN_SPREAD)) - PATROL_SPAWN_SPREAD,
    (random (2 * PATROL_SPAWN_SPREAD)) - PATROL_SPAWN_SPREAD,
    0
];
private _data = createHashMap;
private _speed = PATROL_SPEED_INFANTRY;

if (_patrol getVariable "infantry") then {
    _data set ["units", [] call KPLIB_fnc_enemy_getSquadComposition];
} else {
    private _class = [] call KPLIB_fnc_enemy_getAdaptiveVehicle;

    _speed = PATROL_SPEED_VEHICLE;

    if (
        ([] call KPLIB_fnc_enemy_getReadiness) > PATROL_HELICOPTER_READINESS
        && {(random 100) > PATROL_HELICOPTER_ROLL}
        && {KPLIB_o_helicopters isNotEqualTo []}
        && {[] call KPLIB_fnc_core_isFlyingWeather}
    ) then {
        _class = selectRandom KPLIB_o_helicopters;
        _speed = PATROL_SPEED_HELICOPTER;
    };

    _data set ["vehicle", _class];
    _data set ["vehicleDamage", 0];
};

private _profile = [PATROL_PROFILE_TYPE, KPLIB_side_enemy, _position, [], _speed, _data] call KPLIB_fnc_profile_create;

[_profile, [_profile] call KPLIB_fnc_enemy_planPatrolJob] call KPLIB_fnc_enemy_assignPatrolJob;

_patrol setVariable ["profile", _profile];
_patrol setVariable ["startedAt", CBA_missionTime];
