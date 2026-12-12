
// AI
prisonner_ai = compile preprocessFileLineNumbers "scripts\server\ai\prisonner_ai.sqf";

// Secondary objectives
fob_hunting = compile preprocessFileLineNumbers "scripts\server\secondary\fob_hunting.sqf";
convoy_hijack = compile preprocessFileLineNumbers "scripts\server\secondary\convoy_hijack.sqf";
search_and_rescue = compile preprocessFileLineNumbers "scripts\server\secondary\search_and_rescue.sqf";

execVM "scripts\server\base\startgame.sqf";
execVM "scripts\server\base\huron_manager.sqf";
execVM "scripts\server\base\startvehicle_spawn.sqf";
[] call KPLIB_fnc_createSuppModules;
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
["KPLIB_civilian_event_informantDelivered", {
    params ["_intel"];

    resources_intel = resources_intel + _intel;
    publicVariable "resources_intel";
}] call CBA_fnc_addEventHandler;

["KPLIB_persistence_event_load", {_this call KPLIB_fnc_applySaveData}] call CBA_fnc_addEventHandler;
["KPLIB_persistence_event_save", {_this call KPLIB_fnc_collectSaveData}] call CBA_fnc_addEventHandler;
[] call KPLIB_fnc_persistence_init;
execVM "scripts\server\game\spawn_radio_towers.sqf";
[] call KPLIB_fnc_core_initFpsMarker;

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

["KPLIB_event_fobResourcesSpent", {
    params ["_fobPosition", "_cost"];
    _cost params ["_supplyCost", "_ammoCost", "_fuelCost"];

    stats_supplies_spent = stats_supplies_spent + _supplyCost;
    stats_ammo_spent = stats_ammo_spent + _ammoCost;
    stats_fuel_spent = stats_fuel_spent + _fuelCost;

    [] call KPLIB_fnc_resources_update;
}] call CBA_fnc_addEventHandler;

