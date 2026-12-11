/*
    File: fn_applySaveData.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_load handler for the game state that is not owned by a module yet.
        Initializes the campaign globals from the save data, or with their defaults on a fresh campaign, and spawns the saved objects.
        Each module takes over its own keys as it is extracted.

    Parameter(s):
        _data - Save data [HASHMAP, defaults to empty hashmap]

    Returns:
        Nothing
*/

params [
    ["_data", createHashMap, [createHashMap]]
];

KPLIB_statNames = [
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

{
    missionNamespace setVariable [_x, 0];
} forEach KPLIB_statNames;

{
    _x params ["_name", "_value"];
    if (_name in KPLIB_statNames) then {
        missionNamespace setVariable [_name, _value];
    };
} forEach (_data getOrDefault ["stats", []]);

(_data getOrDefault ["weights", [33, 33, 33]]) params ["_infantryWeight", "_armorWeight", "_airWeight"];
infantry_weight = _infantryWeight;
armor_weight = _armorWeight;
air_weight = _airWeight;

KPLIB_sectors_player = _data getOrDefault ["sectorsPlayer", []];
KPLIB_enemyReadiness = _data getOrDefault ["enemyReadiness", 0];
KPLIB_sectors_fob = _data getOrDefault ["fobs", []];
KPLIB_permissions = _data getOrDefault ["permissions", []];
KPLIB_civ_rep = _data getOrDefault ["civRep", 0];
KPLIB_clearances = _data getOrDefault ["clearances", []];
KPLIB_guerilla_strength = (_data getOrDefault ["guerillaStrength", 0]) max 0;
KPLIB_logistics = _data getOrDefault ["logistics", []];
resources_intel = _data getOrDefault ["intel", 0];
KPLIB_sectorTowers = _data getOrDefault ["sectorTowers", []];
KPLIB_sectorsUnderAttack = [];

KPLIB_classnamesToSave = [toLower KPLIB_b_fobBuilding, toLower KPLIB_b_potato01] + KPLIB_b_deco_classes + KPLIB_b_allVeh_classes + KPLIB_o_allVeh_classes + KPLIB_c_vehicles;
KPLIB_classnamesToSave = KPLIB_classnamesToSave arrayIntersect KPLIB_classnamesToSave;

{
    _x setVariable ["KPLIB_edenObject", true];
} forEach (allMissionObjects "");

if (count _data > 0) then {
    private _resistanceEnemy = [0, 1] select (KPLIB_civ_rep < 25);
    private _resistanceFriendly = [0, 1] select (KPLIB_civ_rep >= -25);

    KPLIB_side_resistance setFriend [KPLIB_side_enemy, _resistanceEnemy];
    KPLIB_side_enemy setFriend [KPLIB_side_resistance, _resistanceEnemy];
    KPLIB_side_resistance setFriend [KPLIB_side_player, _resistanceFriendly];
    KPLIB_side_player setFriend [KPLIB_side_resistance, _resistanceFriendly];

    if (KPLIB_civrep_debug) then {
        [format ["%1 getFriend %2: %3 - %1 getFriend %4: %5", KPLIB_side_resistance, KPLIB_side_enemy, KPLIB_side_resistance getFriend KPLIB_side_enemy, KPLIB_side_player, KPLIB_side_resistance getFriend KPLIB_side_player], "CIVREP"] call KPLIB_fnc_core_log;
    };

    setDate (_data get "dateTime");

    {
        _x params ["_centerPos", "_radius"];
        [_centerPos, _radius] call KPLIB_fnc_createClearance;
    } forEach KPLIB_clearances;

    [_data] call KPLIB_fnc_spawnSavedObjects;
};

KPLIB_vehicle_to_military_base_links = (_data getOrDefault ["vehicleUnlocks", []]) select {
    (_x select 0) in KPLIB_b_vehToUnlock && {(_x select 1) in KPLIB_sectors_military}
};

private _freeVehicles = KPLIB_b_vehToUnlock - (KPLIB_vehicle_to_military_base_links apply {_x select 0});
private _freeBases = KPLIB_sectors_military - (KPLIB_vehicle_to_military_base_links apply {_x select 1});
private _newLinks = (count _freeVehicles) min (count _freeBases);

for "_i" from 1 to _newLinks do {
    KPLIB_vehicle_to_military_base_links pushBack [
        _freeVehicles deleteAt (floor random count _freeVehicles),
        _freeBases deleteAt (floor random count _freeBases)
    ];
};

if (_newLinks > 0) then {
    [format ["Assigned %1 unlockable vehicles to military sectors", _newLinks], "SAVE"] call KPLIB_fnc_core_log;
};

{
    publicVariable _x;
} forEach [
    "stats_civilian_vehicles_seized",
    "stats_ieds_detonated",
    "KPLIB_sectors_player",
    "KPLIB_sectors_fob",
    "KPLIB_sectorsUnderAttack",
    "KPLIB_clearances",
    "KPLIB_vehicle_to_military_base_links",
    "KPLIB_permissions",
    "KPLIB_enemyReadiness",
    "KPLIB_civ_rep",
    "KPLIB_guerilla_strength",
    "KPLIB_logistics",
    "resources_intel",
    "infantry_weight",
    "armor_weight",
    "air_weight"
];
