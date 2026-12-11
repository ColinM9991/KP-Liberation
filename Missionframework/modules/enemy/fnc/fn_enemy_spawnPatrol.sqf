/*
    File: fn_enemy_spawnPatrol.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns the patrol of a slot near an enemy spawn point away from the players, gives it its
        route and hands it to a headless client. Without a spawn point the slot retries later.

    Parameter(s):
        _patrol - Patrol slot [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_patrol", locationNull, [locationNull]]
];

private _marker = [PATROL_SPAWN_MIN_DISTANCE, PATROL_SPAWN_MAX_DISTANCE, true] call KPLIB_fnc_enemy_getSpawnPoint;
private _group = grpNull;

if (_marker isNotEqualTo "") then {
    private _position = (markerPos _marker) vectorAdd [
        (random (2 * PATROL_SPAWN_SPREAD)) - PATROL_SPAWN_SPREAD,
        (random (2 * PATROL_SPAWN_SPREAD)) - PATROL_SPAWN_SPREAD,
        0
    ];

    if (_patrol getVariable "infantry") then {
        _group = createGroup [KPLIB_side_enemy, true];

        {
            [_x, _position, _group, "PRIVATE", 0.5] call KPLIB_fnc_core_createManagedUnit;
        } forEach ([] call KPLIB_fnc_enemy_getSquadComposition);
    } else {
        private _class = [] call KPLIB_fnc_enemy_getAdaptiveVehicle;

        if (
            ([] call KPLIB_fnc_enemy_getReadiness) > PATROL_HELICOPTER_READINESS
            && {(random 100) > PATROL_HELICOPTER_ROLL}
            && {KPLIB_o_helicopters isNotEqualTo []}
        ) then {
            _class = selectRandom KPLIB_o_helicopters;
        };

        _group = group (effectiveCommander ([_position, _class] call KPLIB_fnc_enemy_spawnVehicle));
    };
};

_patrol setVariable ["group", _group];

if (isNull _group) exitWith {
    _patrol setVariable ["readyAt", CBA_missionTime + PATROL_RETRY_MIN + random PATROL_RETRY_RANDOM];
};

_patrol setVariable ["startedAt", CBA_missionTime];

[_group] call KPLIB_fnc_enemy_routePatrol;

private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

if (!isNull _headlessClient) then {
    _group setGroupOwner (owner _headlessClient);
};
