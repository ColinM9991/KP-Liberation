/*
    File: fn_intel_startConvoyHijack.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the convoy hijack mission: an enemy supply convoy with an escort drives a round
        between three spawn points. The mission ends when its ammo truck is stopped, and the ammo
        crates on it are the reward.

    Parameter(s):
        _spawn - Spawn point marker the convoy starts at [STRING, defaults to ""]

    Returns:
        Mission was set up [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_spawn", "", [""]]
];

private _stops = [_spawn];

for "_stop" from 1 to 2 do {
    _stops pushBack ([MISSION_SPAWN_MIN_DISTANCE, MISSION_SPAWN_MAX_DISTANCE, false] call KPLIB_fnc_enemy_getSpawnPoint);
};

private _transportConfig = [KPLIB_transportConfigs, KPLIB_transportConfigs findIf {(_x select 0) == KPLIB_o_transportTruckAmmo}, []] call KPLIB_fnc_core_selectOrDefault;
private _crateCount = (count _transportConfig) - 2;

if ("" in _stops || {_crateCount <= 0}) exitWith {
    ["Convoy hijack mission needs three enemy spawn points and an enemy ammo truck that can carry crates", "ERROR"] call KPLIB_fnc_core_log;
    false
};

private _route = _stops apply {markerPos _x};
private _start = _route select 0;

["KPLIB_core_event_notificationRequested", ["lib_intel_convoy", [markerText ([10000, _start] call KPLIB_fnc_campaign_getNearestSector)]]] call CBA_fnc_globalEvent;

private _scout = [_start getPos [30, 0], KPLIB_o_mrap, true, false] call KPLIB_fnc_enemy_spawnVehicle;
private _escort = [_start getPos [10, 0], selectRandom KPLIB_o_armyVehiclesLight, true, false] call KPLIB_fnc_enemy_spawnVehicle;
private _transport = [_start getPos [10, 180], KPLIB_o_transportTruckAmmo, true, false] call KPLIB_fnc_enemy_spawnVehicle;
private _troopTruck = [_start getPos [30, 180], KPLIB_o_transportTruck, true, true] call KPLIB_fnc_enemy_spawnVehicle;
private _vehicles = [_scout, _escort, _transport, _troopTruck];

for "_crate" from 1 to _crateCount do {
    [[KPLIB_b_crateAmmo, 100, _start getPos [15, 135]] call KPLIB_fnc_resources_createCrate, CONVOY_CRATE_LOAD_RADIUS] call KPLIB_fnc_logistics_loadCrate;
};

private _convoy = group (driver _scout);

((crew _escort) + (crew _transport) + (crew _troopTruck)) joinSilent _convoy;

{
    _x addEventHandler ["HandleDamage", {
        params ["", "", "_damage", "_source"];

        if (side _source isNotEqualTo KPLIB_side_player) exitWith {0};

        _damage
    }];
} forEach _vehicles;

_convoy setFormation "FILE";
_convoy setBehaviour "SAFE";
_convoy setCombatMode "GREEN";
_convoy setSpeedMode "LIMITED";

[_convoy] call KPLIB_fnc_core_resetWaypoints;

{
    [_convoy, _x, 0, ["MOVE"], ["UNCHANGED", "UNCHANGED", "NO CHANGE", 50]] call KPLIB_fnc_core_addWaypoints;
} forEach [_route select 1, _route select 2, _start];

[_convoy, _start, 0, ["CYCLE"], ["UNCHANGED", "UNCHANGED", "NO CHANGE", 50]] call KPLIB_fnc_core_addWaypoints;

private _troops = createGroup [KPLIB_side_enemy, true];

{
    private _soldier = [_x, _start, _troops, "PRIVATE", 0.5] call KPLIB_fnc_core_createManagedUnit;

    _soldier moveInCargo _troopTruck;
} forEach ([] call KPLIB_fnc_enemy_getSquadComposition);

private _markers = [];
private _mark = {
    params ["_name", "_position", "_text", "_size"];

    private _marker = createMarker [format ["KPLIB_intel_convoy%1", _name], _position];
    _marker setMarkerType "o_armor";
    _marker setMarkerColor KPLIB_color_enemyActive;
    _marker setMarkerText (localize _text);
    _marker setMarkerSize [_size, _size];

    _markers pushBack _marker;
};

["", getPos _transport, "STR_SECONDARY_CSAT_CONVOY", 1] call _mark;

{
    [str _forEachIndex, _x, "STR_SECONDARY_CSAT_CONVOY_WP", 0.6] call _mark;
} forEach _route;

[KPLIB_fnc_intel_updateConvoyHijack, CONVOY_INTERVAL, [_vehicles, _convoy, _troops, _markers, false]] call CBA_fnc_addPerFrameHandler;

true
