/*
    File: fn_persistence_migrateLegacySave.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Converts a save array from 0.96.8 and earlier into the key to data hashmap used by the current save format.
        Saves from 0.96.5 to 0.96.8 start with the version array. Older saves start with the player sectors and use a different element order,
        an hour instead of a date, per unit AI group data and two building classnames that have since changed.

    Parameter(s):
        _saveData - Legacy save array [ARRAY, defaults to []]

    Returns:
        Save data [HASHMAP]
*/

params [
    ["_saveData", [], [[]]]
];

private _statNames = [
    "stats_ammo_produced", "stats_ammo_spent", "stats_blufor_soldiers_killed", "stats_blufor_soldiers_recruited", "stats_blufor_teamkills",
    "stats_blufor_vehicles_built", "stats_blufor_vehicles_killed", "stats_civilian_buildings_destroyed", "stats_civilian_vehicles_killed",
    "stats_civilian_vehicles_killed_by_players", "stats_civilian_vehicles_seized", "stats_civilians_healed", "stats_civilians_killed",
    "stats_civilians_killed_by_players", "stats_fobs_built", "stats_fobs_lost", "stats_fuel_produced", "stats_fuel_spent", "stats_hostile_battlegroups",
    "stats_ieds_detonated", "stats_opfor_killed_by_players", "stats_opfor_soldiers_killed", "stats_opfor_vehicles_killed",
    "stats_opfor_vehicles_killed_by_players", "stats_player_deaths", "stats_playtime", "stats_prisoners_captured", "stats_readiness_earned",
    "stats_reinforcements_called", "stats_resistance_killed", "stats_resistance_teamkills", "stats_resistance_teamkills_by_players",
    "stats_secondary_objectives", "stats_sectors_liberated", "stats_sectors_lost", "stats_potato_respawns", "stats_supplies_produced",
    "stats_supplies_spent", "stats_vehicles_recycled"
];

private _data = createHashMap;

if (((_saveData select 0) param [0, ""]) isEqualType 0) exitWith {
    [format ["Migrating save data from version %1", (_saveData select 0) joinString "."], "SAVE"] call KPLIB_fnc_core_log;

    {
        _data set [_x, [_saveData, _forEachIndex + 1, []] call KPLIB_fnc_core_selectOrDefault];
    } forEach [
        "dateTime", "objects", "storages", "stats", "weights", "aiGroups", "sectorsPlayer", "enemyReadiness", "fobs", "permissions",
        "vehicleUnlocks", "civRep", "clearances", "guerillaStrength", "logistics", "production", "productionMarkers", "intel", "mines",
        "crates", "sectorTowers"
    ];

    private _stats = _data get "stats";
    _data set ["stats", _statNames apply {[_x, [_stats, _statNames find _x, 0] call KPLIB_fnc_core_selectOrDefault]}];

    _data
};

["Migrating save data from a version before 0.96.5", "SAVE"] call KPLIB_fnc_core_log;

{
    _x params ["_key", "_index"];
    _data set [_key, _saveData select _index];
} forEach [
    ["sectorsPlayer", 0], ["fobs", 1], ["objects", 2], ["enemyReadiness", 4], ["storages", 5], ["production", 6], ["logistics", 7],
    ["weights", 9], ["vehicleUnlocks", 10], ["permissions", 11], ["intel", 13], ["civRep", 15], ["productionMarkers", 16], ["guerillaStrength", 17]
];

private _hour = _saveData select 3;
_data set ["dateTime", [2045, 6, 6, _hour, 0]];

private _stats = _saveData select 8;
_data set ["stats", [
    ["stats_opfor_soldiers_killed", 0], ["stats_opfor_killed_by_players", 1], ["stats_blufor_soldiers_killed", 2], ["stats_player_deaths", 3],
    ["stats_opfor_vehicles_killed", 4], ["stats_opfor_vehicles_killed_by_players", 5], ["stats_blufor_vehicles_killed", 6],
    ["stats_blufor_soldiers_recruited", 7], ["stats_blufor_vehicles_built", 8], ["stats_civilians_killed", 9], ["stats_civilians_killed_by_players", 10],
    ["stats_sectors_liberated", 11], ["stats_playtime", 12], ["stats_potato_respawns", 13], ["stats_secondary_objectives", 14],
    ["stats_hostile_battlegroups", 15], ["stats_ieds_detonated", 16], ["stats_reinforcements_called", 19], ["stats_prisoners_captured", 20],
    ["stats_blufor_teamkills", 21], ["stats_vehicles_recycled", 22], ["stats_ammo_spent", 23], ["stats_sectors_lost", 24], ["stats_fobs_built", 25],
    ["stats_fobs_lost", 26], ["stats_readiness_earned", 27]
] apply {[_x select 0, [_stats, _x select 1, 0] call KPLIB_fnc_core_selectOrDefault]}];

private _renamedClasses = createHashMapFromArray [
    ["Land_CarService_F", KPLIB_b_logiStation],
    ["Land_Radar_Small_F", KPLIB_b_airControl]
];
{
    _x set [0, _renamedClasses getOrDefault [_x select 0, _x select 0]];
} forEach (_data get "objects");

_data set ["aiGroups", ((_saveData select 12) select {_x isNotEqualTo []}) apply {
    private _leaderPos = (_x select 0) select 1;
    [[_leaderPos select 0, _leaderPos select 1, (_leaderPos select 2) + 0.2], _x apply {_x select 0}]
}];

_data
