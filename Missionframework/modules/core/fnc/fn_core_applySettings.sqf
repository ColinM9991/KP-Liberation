/*
    File: fn_core_applySettings.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Reads the remaining lobby parameters (revive and save wipe) and scales the loaded config values by the mission settings.
        Runs on every machine once the config files are loaded. Every machine reads the same settings and lobby parameters, so nothing is broadcast.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

KPLIB_param_wipeSave = (["WipeSave1", 0] call BIS_fnc_getParamValue) == 1 && {(["WipeSave2", 0] call BIS_fnc_getParamValue) == 1};

if (isClass (configFile >> "CfgPatches" >> "ace_medical")) then {
    bis_reviveParam_mode = 0;
    ["ACE Medical detected. Deactivating BI Revive System.", "SETTINGS"] call KPLIB_fnc_core_log;
} else {
    bis_reviveParam_mode = ["ReviveMode", 1] call BIS_fnc_getParamValue;
    bis_reviveParam_duration = ["ReviveDuration", 6] call BIS_fnc_getParamValue;
    bis_reviveParam_requiredTrait = ["ReviveRequiredTrait", 1] call BIS_fnc_getParamValue;
    bis_reviveParam_medicSpeedMultiplier = ["ReviveMedicSpeedMultiplier", 1] call BIS_fnc_getParamValue;
    bis_reviveParam_requiredItems = ["ReviveRequiredItems", 1] call BIS_fnc_getParamValue;
    bis_reviveParam_unconsciousStateMode = ["UnconsciousStateMode", 0] call BIS_fnc_getParamValue;
    bis_reviveParam_bleedOutDuration = ["ReviveBleedOutDuration", 180] call BIS_fnc_getParamValue;
    bis_reviveParam_forceRespawnDuration = ["ReviveForceRespawnDuration", 10] call BIS_fnc_getParamValue;
};

GREUH_allow_mapmarkers = KPLIB_param_mapMarkers;
GREUH_allow_platoonview = KPLIB_param_mapMarkers;

KPLIB_production_interval = ceil (KPLIB_production_interval / KPLIB_param_resourcesMulti);
KPLIB_battlegroup_size = KPLIB_battlegroup_size * (sqrt KPLIB_param_unitcap) * (sqrt KPLIB_param_aggressivity);
KPLIB_civilians_amount = KPLIB_civilians_amount * KPLIB_param_civActivity;
KPLIB_cap_playerSide = (KPLIB_cap_playerSide * KPLIB_param_unitcap) min 100;
KPLIB_cap_enemySide = KPLIB_cap_enemySide * KPLIB_param_unitcap;
KPLIB_cap_battlegroup = KPLIB_cap_battlegroup * KPLIB_param_unitcap;
KPLIB_cap_patrol = KPLIB_cap_patrol * KPLIB_param_unitcap;

if (!isServer) exitWith {};

KPLIB_victoryCheck = switch (KPLIB_param_victoryCondition) do {
    case 1: {
        {
            (KPLIB_sectors_capital findIf {!(_x in KPLIB_sectors_player)}) == -1
            && {(KPLIB_sectors_military findIf {!(_x in KPLIB_sectors_player)}) == -1}
        }
    };
    case 2: {
        {
            (KPLIB_sectors_capital findIf {!(_x in KPLIB_sectors_player)}) == -1
            && {count (KPLIB_sectors_player - KPLIB_sectors_capital) >= (count (KPLIB_sectors_all - KPLIB_sectors_capital)) * 0.6}
        }
    };
    case 3: {
        {
            (KPLIB_sectors_capital findIf {!(_x in KPLIB_sectors_player)}) == -1
            && {count (KPLIB_sectors_player - KPLIB_sectors_capital) >= (count (KPLIB_sectors_all - KPLIB_sectors_capital)) * 0.8}
        }
    };
    case 4: {
        {count KPLIB_sectors_player == count KPLIB_sectors_all}
    };
    default {
        {(KPLIB_sectors_capital findIf {!(_x in KPLIB_sectors_player)}) == -1}
    };
};

{
    [format ["%1: %2", _x, missionNamespace getVariable _x], "SETTINGS"] call KPLIB_fnc_core_log;
} forEach GVAR(settings);
