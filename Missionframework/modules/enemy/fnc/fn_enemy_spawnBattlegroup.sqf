/*
    File: fn_enemy_spawnBattlegroup.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns a battlegroup at a spawn point near a position and sends it against the players:
        infantry squads, or vehicles that arrive one after the other.

    Parameter(s):
        _marker - Marker to spawn near, "" for anywhere [STRING, defaults to ""]
        _infantryOnly - Spawn infantry squads instead of vehicles [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]],
    ["_infantryOnly", false, [false]]
];

if (KPLIB_endgame isEqualTo 1) exitWith {};

private _spawnMarker = [[2000, 1000] select _infantryOnly, 3000, false, markerPos _marker] call KPLIB_fnc_enemy_getSpawnPoint;

if (_spawnMarker isEqualTo "") exitWith {};

private _position = markerPos _spawnMarker;
private _readiness = PGVAR(readiness, 0);
private _size = (round (KPLIB_battlegroup_size * ([] call KPLIB_fnc_enemy_getStrengthFactor) * (sqrt KPLIB_param_aggressivity))) min BATTLEGROUP_MAX_SIZE;

if (_readiness < 60) then {
    _size = round (_size * 0.65);
};

SVAR(lastBattlegroupTime, CBA_missionTime);

["KPLIB_enemy_event_battlegroupSpawned", [_spawnMarker]] call CBA_fnc_globalEvent;

if (worldName in KPLIB_battlegroup_clearance) then {
    [_position, 15] call KPLIB_fnc_core_clearTerrain;
};

if (_infantryOnly) exitWith {
    private _classes = [KPLIB_o_inf_classes, KPLIB_o_militiaInfantry] select (_readiness < 50);

    for "_squad" from 1 to round ((12 max (_size * 4)) / BATTLEGROUP_SQUAD_SIZE) do {
        private _group = createGroup [KPLIB_side_enemy, true];

        for "_member" from 1 to BATTLEGROUP_SQUAD_SIZE do {
            [selectRandom _classes, _position, _group] call KPLIB_fnc_core_createManagedUnit;
        };

        [_group] call KPLIB_fnc_enemy_enableLambsReinforcements;
        [_group] call KPLIB_fnc_enemy_directBattlegroup;
    };

    ["stats_hostile_battlegroups"] call KPLIB_fnc_campaign_addStat;
};

private _pool = [KPLIB_o_battleGrpVehicles, KPLIB_o_battleGrpVehiclesLight] select (_readiness < 50);
private _classes = [];

for "_vehicle" from 1 to _size do {
    _classes pushBack (selectRandom _pool);
};

[_position, _classes, []] call KPLIB_fnc_enemy_spawnBattlegroupVehicle;
