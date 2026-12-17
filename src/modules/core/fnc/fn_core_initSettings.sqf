/*
    File: fn_core_initSettings.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Registers the mission settings with CBA.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

SVAR(settings, []);

private _mission = [SETTINGS_CATEGORY, localize "STR_SETTINGS_MISSION"];
private _gameplay = [SETTINGS_CATEGORY, localize "STR_SETTINGS_GAMEPLAY"];
private _technical = [SETTINGS_CATEGORY, localize "STR_SETTINGS_TECHNICAL"];
private _debug = [SETTINGS_CATEGORY, localize "STR_SETTINGS_DEBUG"];

private _disabled = localize "STR_PARAMS_DISABLED";

private _addCheckbox = {
    params ["_variable", "_title", "_category", "_default", ["_needRestart", true]];

    [_variable, "CHECKBOX", localize _title, _category, _default, 1, {}, _needRestart] call CBA_fnc_addSetting;
    GVAR(settings) pushBack _variable;
};

private _addList = {
    params ["_variable", "_title", "_category", "_values", "_labels", "_default"];

    [_variable, "LIST", localize _title, _category, [_values, _labels, _values find _default], 1, {}, true] call CBA_fnc_addSetting;
    GVAR(settings) pushBack _variable;
};

["KPLIB_param_unitcap", "STR_PARAMS_UNITCAP", _mission,
    [0.5, 0.75, 1, 1.25, 1.5, 2],
    ["STR_PARAMS_UNITCAP1", "STR_PARAMS_UNITCAP2", "STR_PARAMS_UNITCAP3", "STR_PARAMS_UNITCAP4", "STR_PARAMS_UNITCAP5", "STR_PARAMS_UNITCAP6"] apply {localize _x},
    0.75
] call _addList;
["KPLIB_param_profileRange", "STR_PARAMS_PROFILERANGE", _mission,
    [1000, 1500, 2000, 2500, 3000],
    ["1000", "1500", "2000", "2500", "3000"],
    1500
] call _addList;
["KPLIB_param_iedDensity", "STR_PARAMS_IEDDENSITY", _mission,
    [0, 0.5, 1, 2],
    [_disabled, localize "STR_PARAMS_IEDDENSITY_LOW", localize "STR_PARAMS_IEDDENSITY_NORMAL", localize "STR_PARAMS_IEDDENSITY_HIGH"],
    1
] call _addList;
["KPLIB_param_iedAreaLimit", "STR_PARAMS_IEDAREALIMIT", _mission,
    [1, 2, 3, 4, 5, 6],
    ["1", "2", "3", "4", "5", "6"],
    3
] call _addList;
["KPLIB_param_iedAreaRadius", "STR_PARAMS_IEDAREARADIUS", _mission,
    [250, 500, 750, 1000, 1500],
    ["250 m", "500 m", "750 m", "1000 m", "1500 m"],
    500
] call _addList;
["KPLIB_param_suicideBombers", "STR_PARAMS_SUICIDEBOMBERS", _mission, true] call _addCheckbox;
["KPLIB_param_difficulty", "STR_PARAMS_DIFFICULTY", _mission,
    [0.5, 0.75, 1, 1.25, 1.5, 2, 4, 10],
    ["STR_PARAMS_DIFFICULTY1", "STR_PARAMS_DIFFICULTY2", "STR_PARAMS_DIFFICULTY3", "STR_PARAMS_DIFFICULTY4", "STR_PARAMS_DIFFICULTY5", "STR_PARAMS_DIFFICULTY6", "STR_PARAMS_DIFFICULTY7", "STR_PARAMS_DIFFICULTY8"] apply {localize _x},
    2
] call _addList;
["KPLIB_param_aggressivity", "STR_AGGRESSIVITY_PARAM", _mission,
    [0.25, 0.5, 1, 2, 4],
    ["STR_AGGRESSIVITY_PARAM0", "STR_AGGRESSIVITY_PARAM1", "STR_AGGRESSIVITY_PARAM2", "STR_AGGRESSIVITY_PARAM3", "STR_AGGRESSIVITY_PARAM4"] apply {localize _x},
    2
] call _addList;
["KPLIB_param_adaptive", "STR_PARAM_ADAPT_TO_PLAYERCOUNT", _mission, true] call _addCheckbox;
["KPLIB_param_civActivity", "STR_PARAMS_CIVILIANS", _mission,
    [0, 0.5, 1, 2],
    ["STR_PARAMS_CIVILIANS1", "STR_PARAMS_CIVILIANS2", "STR_PARAMS_CIVILIANS3", "STR_PARAMS_CIVILIANS4"] apply {localize _x},
    1
] call _addList;
["KPLIB_param_firstFobBuilt", "STR_PARAMS_FIRSTFOB", _mission, false] call _addCheckbox;
["KPLIB_param_fobVehicle", "STR_PARAMS_FIRSTFOBVEHICLE", _mission,
    [false, true],
    ["STR_PARAMS_FIRSTFOBVEHICLE_CONTAINTER", "STR_PARAMS_FIRSTFOBVEHICLE_TRUCK"] apply {localize _x},
    false
] call _addList;
["KPLIB_param_maxFobs", "STR_PARAM_FOBS_COUNT", _mission,
    [3, 5, 7, 10, 15, 20, 26],
    [3, 5, 7, 10, 15, 20, 26] apply {str _x},
    5
] call _addList;
["KPLIB_param_maxSquadSize", "STR_PARAM_SQUAD_SIZE", _mission,
    [0, 1, 2, 4, 6, 8, 10, 12, 16, 20, 24, 30, 36],
    [0, 1, 2, 4, 6, 8, 10, 12, 16, 20, 24, 30, 36] apply {str _x},
    12
] call _addList;
["KPLIB_param_bluforDefenders", "STR_PARAM_BLUFOR_DEFENDERS", _mission, true] call _addCheckbox;
["KPLIB_param_autodanger", "STR_PARAM_AUTODANGER", _mission, true] call _addCheckbox;
["KPLIB_param_sectorObjectives", "STR_PARAMS_SECTOROBJECTIVES", _mission, true] call _addCheckbox;
["KPLIB_param_timeMulti", "STR_PARAMS_DAYDURATION", _mission,
    [8, 6, 4, 3, 2, 1],
    [8, 6, 4, 3, 2, 1] apply {str (24 / _x)},
    4
] call _addList;
["KPLIB_param_shorterNights", "STR_SHORTER_NIGHTS_PARAM", _mission, true] call _addCheckbox;
["KPLIB_param_weather", "STR_WEATHER_PARAM", _mission,
    [1, 2, 3],
    ["STR_WEATHER_PARAM1", "STR_WEATHER_PARAM2", "STR_WEATHER_PARAM3"] apply {localize _x},
    3
] call _addList;
["KPLIB_param_vanillaFog", "STR_FOG_PARAM", _mission, true] call _addCheckbox;
["KPLIB_param_resourcesMulti", "STR_PARAMS_RESOURCESMULTIPLIER", _mission,
    [0.25, 0.5, 0.75, 1, 1.25, 1.5, 2, 3],
    [0.25, 0.5, 0.75, 1, 1.25, 1.5, 2, 3] apply {format ["x%1", _x]},
    1
] call _addList;
["KPLIB_param_arsenalType", "STR_PARAMS_ARSENAL", _mission,
    [false, true],
    ["STR_PARAMS_ARSENAL_BI", "STR_PARAMS_ARSENAL_ACE"] apply {localize _x},
    true
] call _addList;
["KPLIB_param_directArsenal", "STR_PARAMS_DIRECTARSENAL", _mission, false] call _addCheckbox;
["KPLIB_param_victoryCondition", "STR_PARAMS_VICTORYCONDITION", _mission,
    [0, 1, 2, 3, 4],
    ["STR_PARAMS_VICTORYCONDITION_0", "STR_PARAMS_VICTORYCONDITION_1", "STR_PARAMS_VICTORYCONDITION_2", "STR_PARAMS_VICTORYCONDITION_3", "STR_PARAMS_VICTORYCONDITION_4"] apply {localize _x},
    1
] call _addList;

["KPLIB_param_fatigue", "STR_PARAMS_FATIGUE", _gameplay, false] call _addCheckbox;
["KPLIB_param_weaponSway", "STR_PARAM_WEAPSWAY", _gameplay, false] call _addCheckbox;
["KPLIB_param_useArsenalPreset", "STR_PARAMS_ARSENALUSEPRESET", _gameplay,
    [false, true],
    ["STR_PARAMS_NORESTRICTIONS", "STR_PARAMS_USEPRESET"] apply {localize _x},
    true
] call _addList;
["KPLIB_param_mapMarkers", "STR_PARAMS_MAPMARKERS", _gameplay, true] call _addCheckbox;
["KPLIB_param_mobileRespawn", "STR_PARAMS_MOBILERESPAWN", _gameplay, true] call _addCheckbox;
["KPLIB_param_mobileRespawnCooldown", "STR_PARAM_RESPAWN_COOLDOWN", _gameplay,
    [0, 300, 600, 900, 1200, 1800, 3600],
    [_disabled, "5", "10", "15", "20", "30", "60"],
    300
] call _addList;
["KPLIB_param_playerPersistence", "STR_PARAMS_PLAYERPERSISTENCE", _gameplay,
    [0, 24, 72, 168],
    [_disabled, "24", "72", "168"],
    72
] call _addList;
["KPLIB_param_mobileArsenal", "STR_PARAMS_MOBILEARSENAL", _gameplay, true] call _addCheckbox;
["KPLIB_param_attackedFobRespawn", "STR_PARAMS_ATTACKEDSECTORRESPAWN", _gameplay, false] call _addCheckbox;
["KPLIB_param_logistic", "STR_PARAMS_AILOGISTICS", _gameplay, true] call _addCheckbox;
["KPLIB_param_buildingDamaged", "STR_PARAM_CR_BUILDING", _gameplay,
    [false, true],
    ["STR_PARAM_CR_DESTROYED", "STR_PARAM_CR_DAMAGED"] apply {localize _x},
    false
] call _addList;
["KPLIB_param_halo", "STR_HALO_PARAM", _gameplay,
    [1, 5, 10, 15, 20, 30, 0],
    (["STR_HALO_PARAM1", "STR_HALO_PARAM2", "STR_HALO_PARAM3", "STR_HALO_PARAM4", "STR_HALO_PARAM5", "STR_HALO_PARAM6"] apply {localize _x}) + [_disabled],
    5
] call _addList;
["KPLIB_param_clearCargo", "STR_PARAM_CLEAR_CARGO", _gameplay, true] call _addCheckbox;
["KPLIB_param_allowEnemiesInImmobile", "STR_PARAM_ALLOW_ENEMIES_IN_IMMOBILE", _gameplay,
    [0, 25, 50, 75, 100],
    [_disabled, "25%", "50%", "75%", "100%"],
    50
] call _addList;
["KPLIB_param_maxDespawnDelay", "STR_PARAM_DELAY_DESPAWN_MAX", _gameplay,
    [0, 5, 10, 15, 20, 25, 30],
    [_disabled, "5", "10", "15", "20", "25", "30"],
    5
] call _addList;
["KPLIB_param_zeusCommander", "STR_PARAM_COMMANDERZEUS", _gameplay, false] call _addCheckbox;
["KPLIB_param_zeusLimited", "STR_PARAM_LIMITEDZEUS", _gameplay, true] call _addCheckbox;
["KPLIB_param_zeusAddEnemies", "STR_PARAM_ZEUSADDENEMIES", _gameplay, false] call _addCheckbox;
["KPLIB_param_highCommand", "STR_PARAM_HIGHCOMMAND", _gameplay, true] call _addCheckbox;
["KPLIB_param_supportModule", "STR_PARAM_SUPPMOD", _gameplay,
    [0, 1, 2],
    [_disabled, localize "STR_PARAM_SUPPMOD_CMDRANDWHITELIST", localize "STR_PARAM_SUPPMOD_EVERYONE"],
    1
] call _addList;
["KPLIB_param_tutorial", "STR_PARAM_TUTORIAL", _gameplay, false] call _addCheckbox;

["KPLIB_param_permissions", "STR_PERMISSIONS_PARAM", _technical, true] call _addCheckbox;
["KPLIB_param_vehicleCleanup", "STR_CLEANUP_PARAM", _technical,
    [0, 1, 2, 4],
    [_disabled, localize "STR_CLEANUP_PARAM1", localize "STR_CLEANUP_PARAM2", localize "STR_CLEANUP_PARAM3"],
    2
] call _addList;
["KPLIB_param_introCinematic", "STR_PARAMS_INTRO", _technical, false] call _addCheckbox;
["KPLIB_param_deployCinematic", "STR_PARAMS_DEPLOYMENTCAMERA", _technical, false] call _addCheckbox;
["KPLIB_param_cmdrWhitelist", "STR_WHITELIST_PARAM", _technical, true] call _addCheckbox;
["KPLIB_param_restart", "STR_RESTART_PARAM", _technical,
    [0, 1, 2, 3, 4, 5, 6],
    [_disabled, "1", "2", "3", "4", "5", "6"],
    0
] call _addList;

["KPLIB_asymmetric_debug", "STR_PARAMS_DEBUG_ASYMMETRIC", _debug, false, false] call _addCheckbox;
["KPLIB_civinfo_debug", "STR_PARAMS_DEBUG_CIVINFO", _debug, false, false] call _addCheckbox;
["KPLIB_civrep_debug", "STR_PARAMS_DEBUG_CIVREP", _debug, false, false] call _addCheckbox;
["KPLIB_highcommand_debug", "STR_PARAM_DEBUG_HIGHCOMMAND", _debug, false, false] call _addCheckbox;
["KPLIB_kill_debug", "STR_PARAMS_DEBUG_KILL", _debug, false, false] call _addCheckbox;
["KPLIB_logistic_debug", "STR_PARAMS_DEBUG_LOGISTIC", _debug, false, false] call _addCheckbox;
["KPLIB_production_debug", "STR_PARAMS_DEBUG_PRODUCTION", _debug, false, false] call _addCheckbox;
["KPLIB_savegame_debug", "STR_PARAMS_DEBUG_SAVE", _debug, false, false] call _addCheckbox;
["KPLIB_sectorspawn_debug", "STR_PARAMS_DEBUG_SECTORSPAWN", _debug, false, false] call _addCheckbox;
