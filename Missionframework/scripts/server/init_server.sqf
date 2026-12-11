KPLIB_use_liberation_civilians = !(isClass (configfile >> "CfgPatches" >> "grad_civs_main"));
publicVariable "KPLIB_use_liberation_civilians";

// AI
add_civ_waypoints = compile preprocessFileLineNumbers "scripts\server\ai\add_civ_waypoints.sqf";
add_defense_waypoints = compile preprocessFileLineNumbers "scripts\server\ai\add_defense_waypoints.sqf";
battlegroup_ai = compile preprocessFileLineNumbers "scripts\server\ai\battlegroup_ai.sqf";
building_defence_ai = compile preprocessFileLineNumbers "scripts\server\ai\building_defence_ai.sqf";
patrol_ai = compile preprocessFileLineNumbers "scripts\server\ai\patrol_ai.sqf";
prisonner_ai = compile preprocessFileLineNumbers "scripts\server\ai\prisonner_ai.sqf";
troup_transport = compile preprocessFileLineNumbers "scripts\server\ai\troup_transport.sqf";

// Battlegroup
spawn_air = compile preprocessFileLineNumbers "scripts\server\battlegroup\spawn_air.sqf";
spawn_battlegroup = compile preprocessFileLineNumbers "scripts\server\battlegroup\spawn_battlegroup.sqf";

// Patrol
manage_one_patrol = compile preprocessFileLineNumbers "scripts\server\patrols\manage_one_patrol.sqf";
reinforcements_manager = compile preprocessFileLineNumbers "scripts\server\patrols\reinforcements_manager.sqf";
send_paratroopers = compile preprocessFileLineNumbers "scripts\server\patrols\send_paratroopers.sqf";

// Secondary objectives
fob_hunting = compile preprocessFileLineNumbers "scripts\server\secondary\fob_hunting.sqf";
convoy_hijack = compile preprocessFileLineNumbers "scripts\server\secondary\convoy_hijack.sqf";
search_and_rescue = compile preprocessFileLineNumbers "scripts\server\secondary\search_and_rescue.sqf";

// Sector
ied_manager = compile preprocessFileLineNumbers "scripts\server\sector\ied_manager.sqf";

execVM "scripts\server\base\startgame.sqf";
execVM "scripts\server\base\huron_manager.sqf";
execVM "scripts\server\base\startvehicle_spawn.sqf";
[] call KPLIB_fnc_createSuppModules;
execVM "scripts\server\battlegroup\counter_battlegroup.sqf";
execVM "scripts\server\battlegroup\random_battlegroups.sqf";
execVM "scripts\server\battlegroup\readiness_increase.sqf";
execVM "scripts\server\game\cleanup_vehicles.sqf";
if (!KPLIB_param_vanillaFog) then {execVM "scripts\server\game\fucking_set_fog.sqf";};
execVM "scripts\server\game\manage_time.sqf";
execVM "scripts\server\game\manage_weather.sqf";
execVM "scripts\server\game\playtime.sqf";
["KPLIB_campaign_event_sectorActivated", {
    params ["_sector"];

    if (_sector in KPLIB_sectors_factory || _sector in KPLIB_sectors_city) then {
        [_sector] call KPLIB_fnc_spawnSectorCrates;
    };
    if (_sector in KPLIB_sectors_military) then {
        [_sector] call KPLIB_fnc_spawnSectorIntel;
    };
}] call CBA_fnc_addEventHandler;
["KPLIB_campaign_event_sectorCaptured", {
    params ["_sector"];

    [_sector] spawn F_cr_liberatedSector;
    if ((random 100) <= KPLIB_cr_wounded_chance || (count ([] call KPLIB_fnc_campaign_getPlayerSectors)) == 1) then {
        [_sector] spawn civrep_wounded_civs;
    };
    asymm_blocked_sectors pushBack [_sector, time];
    publicVariable "asymm_blocked_sectors";
}] call CBA_fnc_addEventHandler;
["KPLIB_fob_event_built", {
    params ["_fobPos"];

    if !(KPLIB_use_liberation_civilians) then {
        [[_fobPos, 150, 150, 0, false]] call grad_civs_common_fnc_addExclusionZone;
        publicVariable "grad_civs_common_exclusion_zones";
    };
}] call CBA_fnc_addEventHandler;
["KPLIB_logistics_event_vehicleSeized", {
    [0] remoteExec ["KPLIB_fnc_crGlobalMsg"];
    [KPLIB_cr_vehicle_penalty, true] call F_cr_changeCR;
    stats_civilian_vehicles_seized = stats_civilian_vehicles_seized + 1;
}] call CBA_fnc_addEventHandler;
["KPLIB_logistics_event_convoyAmbushed", {
    _this spawn logistic_convoy_ambush;
}] call CBA_fnc_addEventHandler;
["KPLIB_persistence_event_load", {_this call KPLIB_fnc_applySaveData}] call CBA_fnc_addEventHandler;
["KPLIB_persistence_event_save", {_this call KPLIB_fnc_collectSaveData}] call CBA_fnc_addEventHandler;
[] call KPLIB_fnc_persistence_init;
execVM "scripts\server\game\spawn_radio_towers.sqf";
[] call KPLIB_fnc_core_initFpsMarker;
if (KPLIB_use_liberation_civilians) then {
	manage_one_civilian_patrol = compileFinal preprocessFileLineNumbers "scripts\server\patrols\manage_one_civilian_patrol.sqf";
	execVM "scripts\server\patrols\civilian_patrols.sqf";
} else {
    execVM "scripts\server\patrols\init_grad_civs.sqf";
};
execVM "scripts\server\patrols\manage_patrols.sqf";
execVM "scripts\server\patrols\reinforcements_resetter.sqf";


// Select FOB templates
switch (KPLIB_presetEnemy) do {
    case 1: {
        KPLIB_fob_templates = [
            "fobhunt_templates\apex\template1.sqf",
            "fobhunt_templates\apex\template2.sqf",
            "fobhunt_templates\apex\template3.sqf",
            "fobhunt_templates\apex\template4.sqf",
            "fobhunt_templates\apex\template5.sqf"
        ];
    };
    case 12: {
        KPLIB_fob_templates = [
            "fobhunt_templates\unsung\template1.sqf",
            "fobhunt_templates\unsung\template2.sqf",
            "fobhunt_templates\unsung\template3.sqf",
            "fobhunt_templates\unsung\template4.sqf",
            "fobhunt_templates\unsung\template5.sqf"
        ];
    };
    default {
        KPLIB_fob_templates = [
            "fobhunt_templates\default\template1.sqf",
            "fobhunt_templates\default\template2.sqf",
            "fobhunt_templates\default\template3.sqf",
            "fobhunt_templates\default\template4.sqf",
            "fobhunt_templates\default\template5.sqf",
            "fobhunt_templates\default\template6.sqf",
            "fobhunt_templates\default\template7.sqf",
            "fobhunt_templates\default\template8.sqf",
            "fobhunt_templates\default\template9.sqf",
            "fobhunt_templates\default\template10.sqf"
        ];
    };
};

// Civil Reputation
execVM "scripts\server\civrep\init_module.sqf";

// Civil Informant
execVM "scripts\server\civinformant\init_module.sqf";

// Asymmetric Threats
execVM "scripts\server\asymmetric\init_module.sqf";

[] call KPLIB_fnc_core_initGroupCleanup;

{
    if ((_x != player) && (_x distance (markerPos KPLIB_respawn_marker) < 200 )) then {
        deleteVehicle _x;
    };
} forEach allUnits;

// Server Restart Script from K4s0
if (KPLIB_param_restart > 0) then {
    execVM "scripts\server\game\server_restart.sqf";
};

// Server event(s)
["KPLIB_ResetBattleGroups", {
    {
        if (_x getVariable ["KPLIB_isBattleGroup", false]) then {
            [_x] call battlegroup_ai;
        }
    } foreach allGroups;
}] call CBA_fnc_addEventHandler;

["KPLIB_event_fobResourcesSpent", {
    params ["_fobPosition", "_cost"];
    _cost params ["_supplyCost", "_ammoCost", "_fuelCost"];

    stats_supplies_spent = stats_supplies_spent + _supplyCost;
    stats_ammo_spent = stats_ammo_spent + _ammoCost;
    stats_fuel_spent = stats_fuel_spent + _fuelCost;

    [] call KPLIB_fnc_resources_update;
}] call CBA_fnc_addEventHandler;

addMissionEventHandler ["EntityKilled", {
    params ["_unit", "_killer"];
    [_unit, _killer] call kill_manager;
}]
