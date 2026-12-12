/*
    File: fn_enemy_spawnBattlegroupVehicle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns the next vehicle of a battlegroup and schedules the one after it. Troop transports
        bring infantry or paratroopers along. After the last vehicle the battlegroup is finished off:
        air support, readiness cost and the move to a headless client.

    Parameter(s):
        _position - Position the battlegroup spawns at [ARRAY, defaults to [0, 0, 0]]
        _classes - Vehicle classes still to spawn [ARRAY, defaults to []]
        _groups - Groups spawned so far [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_classes", [], [[]]],
    ["_groups", [], [[]]]
];

if (_classes isEqualTo []) exitWith {
    private _objective = [_position] call KPLIB_fnc_enemy_getNearestObjective;

    if (KPLIB_param_aggressivity > ATTACK_MIN_AGGRESSIVITY) then {
        [_objective] call KPLIB_fnc_enemy_spawnAirWing;
    };

    [-(round ((count _groups) + random (count _groups)))] call KPLIB_fnc_enemy_addReadiness;
    ["stats_hostile_battlegroups"] call KPLIB_fnc_campaign_addStat;

    {
        private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

        if (!isNull _headlessClient) then {
            _x setGroupOwner (owner _headlessClient);
        };
    } forEach (_groups select {local _x});
};

private _class = _classes deleteAt 0;
private _vehicle = [_position, _class] call KPLIB_fnc_enemy_spawnVehicle;

if (!isNull _vehicle) then {
    private _group = group (effectiveCommander _vehicle);

    [_group] call KPLIB_fnc_enemy_directBattlegroup;
    _groups pushBack _group;

    if (_class in KPLIB_o_troopTransports && {([] call KPLIB_fnc_core_getEnemyCount) < KPLIB_cap_battlegroup}) then {
        if (_vehicle isKindOf "Air") then {
            [[_position] call KPLIB_fnc_enemy_getNearestObjective, _vehicle] call KPLIB_fnc_enemy_sendParatroopers;
        } else {
            [_vehicle] call KPLIB_fnc_enemy_transportTroops;
        };
    };
};

[KPLIB_fnc_enemy_spawnBattlegroupVehicle, [_position, _classes, _groups], BATTLEGROUP_SPAWN_INTERVAL] call CBA_fnc_waitAndExecute;
