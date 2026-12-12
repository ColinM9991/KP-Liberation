
execVM "scripts\server\base\startgame.sqf";
execVM "scripts\server\base\huron_manager.sqf";
execVM "scripts\server\base\startvehicle_spawn.sqf";
[] call KPLIB_fnc_createSuppModules;
execVM "scripts\server\game\cleanup_vehicles.sqf";
if (!KPLIB_param_vanillaFog) then {execVM "scripts\server\game\fucking_set_fog.sqf";};
execVM "scripts\server\game\manage_time.sqf";
execVM "scripts\server\game\manage_weather.sqf";
execVM "scripts\server\game\playtime.sqf";
["KPLIB_persistence_event_load", {_this call KPLIB_fnc_applySaveData}] call CBA_fnc_addEventHandler;
["KPLIB_persistence_event_save", {_this call KPLIB_fnc_collectSaveData}] call CBA_fnc_addEventHandler;
[] call KPLIB_fnc_persistence_init;
execVM "scripts\server\game\spawn_radio_towers.sqf";
[] call KPLIB_fnc_core_initFpsMarker;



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

