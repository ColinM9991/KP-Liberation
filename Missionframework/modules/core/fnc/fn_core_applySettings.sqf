/*
    File: fn_core_applySettings.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Applies the remaining lobby parameters and scales the config values by the mission settings.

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

KPLIB_production_interval = ceil (KPLIB_production_interval / KPLIB_param_resourcesMulti);
KPLIB_battlegroup_size = KPLIB_battlegroup_size * (sqrt KPLIB_param_unitcap) * (sqrt KPLIB_param_aggressivity);
KPLIB_civilians_amount = KPLIB_civilians_amount * KPLIB_param_civActivity;
KPLIB_cap_playerSide = (KPLIB_cap_playerSide * KPLIB_param_unitcap) min 100;
KPLIB_cap_enemySide = KPLIB_cap_enemySide * KPLIB_param_unitcap;
KPLIB_cap_battlegroup = KPLIB_cap_battlegroup * KPLIB_param_unitcap;
KPLIB_cap_patrol = KPLIB_cap_patrol * KPLIB_param_unitcap;

{
    [format ["%1: %2", _x, missionNamespace getVariable _x], "SETTINGS"] call KPLIB_fnc_core_log;
} forEach GVAR(settings);
