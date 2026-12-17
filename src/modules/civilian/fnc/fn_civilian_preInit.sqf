/*
    File: fn_civilian_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets up the civilian module.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

KPLIB_civilianLogic = createHashMap;

SVAR(ignoredBuildings, []);
SVAR(sectorBuildings, createHashMap);
SVAR(sectorUnits, createHashMap);
SVAR(populationSteps, createHashMap);
SVAR(sectorGuerilla, createHashMap);
SVAR(blockedSectors, createHashMap);
SVAR(wounded, []);
SVAR(iedSites, []);
SVAR(iedPropCache, []);
SVAR(ambushes, []);
SVAR(patrols, []);
SVAR(cells, createHashMap);
SVAR(cellTimes, createHashMap);
SVAR(townReputation, createHashMap);
SVAR(civilAffairs, createHashMap);
SVAR(questionedTowns, createHashMap);
SVAR(tipCount, 0);

KPLIB_use_liberation_civilians = !isClass (configFile >> "CfgPatches" >> "grad_civs_main");

["civilAffairs", "KPLIB_b_civilAffairs", "STR_FOB_UPGRADE_CIVIL_AFFAIRS", "Land_Cargo_House_V2_F", [300, 0, 0]] call KPLIB_fnc_fob_registerUpgrade;

if (isServer) then {
    [PATROL_PROFILE_TYPE, createHashMapFromArray [
        ["spawn", KPLIB_fnc_civilian_spawnPatrol],
        ["despawn", KPLIB_fnc_civilian_despawnPatrol]
    ]] call KPLIB_fnc_profile_registerType;

    [CELL_PROFILE_TYPE, createHashMapFromArray [
        ["spawn", KPLIB_fnc_civilian_spawnCell],
        ["despawn", KPLIB_fnc_civilian_despawnCell],
        ["getStrength", {
            params ["_profile"];

            ([_profile, "data", createHashMap] call KPLIB_fnc_profile_get) getOrDefault ["count", 0]
        }],
        ["takeLosses", {
            params ["_profile", "_losses"];

            private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
            private _count = ((_data getOrDefault ["count", 0]) - round _losses) max 0;

            _data set ["count", _count];

            _count > 0
        }]
    ]] call KPLIB_fnc_profile_registerType;

    ["hostages", createHashMapFromArray [
        ["title", "STR_OBJECTIVE_HOSTAGES"],
        ["description", "STR_OBJECTIVE_HOSTAGES_TASK"],
        ["taskType", "help"],
        ["sectorTypes", ["city", "capital"]],
        ["canHold", true],
        ["create", KPLIB_fnc_civilian_createHostages]
    ]] call KPLIB_fnc_campaign_registerObjective;

    ["KPLIB_campaign_event_objectiveSecured", {
        params [["_marker", "", [""]], "", ["_name", "", [""]], ["_kind", "", [""]], ["_position", [0, 0, 0], [[]]]];

        if (_kind isEqualTo "hostages" && {_name isNotEqualTo ""}) then {
            [_marker, _position] call KPLIB_fnc_civilian_freeHostages;
        };
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_persistence_event_load", KPLIB_fnc_civilian_load] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_save", KPLIB_fnc_civilian_save] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_loaded", {[] call KPLIB_fnc_civilian_start;}] call CBA_fnc_addEventHandler;

    ["EntityKilled", {_this call KPLIB_fnc_civilian_handleKill;}] call KPLIB_fnc_core_addMissionEventHandler;

    ["KPLIB_campaign_event_sectorActivated", KPLIB_fnc_civilian_requestPopulation] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_sectorDeactivated", {
        ["KPLIB_civilian_event_populationReleased", _this] call CBA_fnc_globalEvent;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_sectorCaptured", KPLIB_fnc_civilian_handleCapture] call CBA_fnc_addEventHandler;
    ["KPLIB_civilian_event_questioned", KPLIB_fnc_civilian_answerQuestion] call CBA_fnc_addEventHandler;

    ["KPLIB_fob_event_built", {
        params [["_position", [0, 0, 0], [[]]]];

        if (KPLIB_use_liberation_civilians) exitWith {};

        [_position, GRAD_CIVS_FOB_EXCLUSION] call KPLIB_fnc_civilian_addGradCivsExclusion;
        publicVariable "grad_civs_common_exclusion_zones";
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_logistics_event_vehicleSeized", {
        ["KPLIB_civilian_event_message", ["STR_CR_VEHICLEMSG", []]] call CBA_fnc_globalEvent;
        [-KPLIB_cr_vehicle_penalty] call KPLIB_fnc_civilian_changeReputation;
        ["stats_civilian_vehicles_seized"] call KPLIB_fnc_campaign_addStat;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_logistics_event_convoyAdvanced", KPLIB_fnc_civilian_tryConvoyAmbush] call CBA_fnc_addEventHandler;

    ["KPLIB_civilian_event_guerillaStrengthChangeRequested", KPLIB_fnc_civilian_addGuerillaStrength] call CBA_fnc_addEventHandler;
    ["KPLIB_civilian_event_iedSitesRequested", KPLIB_fnc_civilian_requestIedSites] call CBA_fnc_addEventHandler;
    ["KPLIB_civilian_event_iedSearchRequested", KPLIB_fnc_civilian_searchIedProp] call CBA_fnc_addEventHandler;
    ["KPLIB_civilian_event_iedHit", KPLIB_fnc_civilian_handleIedHit] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_iedsPlanted", {
        params [["_position", [0, 0, 0], [[]]]];

        [_position, IED_PLANT_COUNT, IED_PLANT_RADIUS, KPLIB_side_enemy] call KPLIB_fnc_civilian_planIedSites;
    }] call CBA_fnc_addEventHandler;
};

["KPLIB_civilian_event_iedArmed", KPLIB_fnc_civilian_addIedHitHandler] call CBA_fnc_addEventHandler;

if (isServer || !hasInterface) then {
    SVAR(ignoredBuildings, [] call KPLIB_fnc_civilian_getIgnoredBuildings);

    ["KPLIB_civilian_event_populationRequested", KPLIB_fnc_civilian_populateSector] call CBA_fnc_addEventHandler;
    ["KPLIB_civilian_event_populationReleased", KPLIB_fnc_civilian_releaseSector] call CBA_fnc_addEventHandler;
    ["KPLIB_civilian_event_ambushRequested", KPLIB_fnc_civilian_spawnAmbush] call CBA_fnc_addEventHandler;
};

if (hasInterface) then {
    ["KPLIB_civilian_event_message", KPLIB_fnc_civilian_showMessage] call CBA_fnc_addEventHandler;
    ["KPLIB_core_event_playerSpawned", KPLIB_fnc_civilian_addQuestionAction] call CBA_fnc_addEventHandler;
    ["KPLIB_core_event_playerSpawned", KPLIB_fnc_civilian_addIedAction] call CBA_fnc_addEventHandler;
    ["KPLIB_civilian_event_woundedSpawned", KPLIB_fnc_civilian_addHealAction] call CBA_fnc_addEventHandler;
};

["Module initialized", "CIVILIAN"] call KPLIB_fnc_core_log;
