/*
    File: fn_resources_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the replicated resources state on the server and registers the module's event handlers.
        Runs on every machine before mission objects are initialized.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

["barracks", "KPLIB_b_barracks", "STR_FOB_UPGRADE_BARRACKS", "Land_Cargo_HQ_V2_F", [400, 0, 0]] call KPLIB_fnc_fob_registerUpgrade;

if (isServer) then {
    ["cache", createHashMapFromArray [
        ["title", "STR_OBJECTIVE_CACHE"],
        ["description", "STR_OBJECTIVE_CACHE_TASK"],
        ["taskType", "destroy"],
        ["sectorTypes", ["city", "military", "factory", "capital"]],
        ["canHold", true],
        ["create", KPLIB_fnc_resources_createCache]
    ]] call KPLIB_fnc_campaign_registerObjective;

    ["KPLIB_campaign_event_objectiveSecured", {
        params ["", "", ["_name", "", [""]], ["_kind", "", [""]], ["_position", [0, 0, 0], [[]]]];

        if (_kind isEqualTo "cache" && {_name isNotEqualTo ""}) then {
            [KPLIB_b_crateAmmo, CACHE_CRATE_AMOUNT, _position] call KPLIB_fnc_resources_createCrate;
        };
    }] call CBA_fnc_addEventHandler;

    KPLIB_resourcesLogic = [true] call CBA_fnc_createNamespace;
    publicVariable "KPLIB_resourcesLogic";

    SVAR(startCratesPending, false);
    SVAR(fobBalances, createHashMap);
    SVAR(updatePositions, []);
    SVAR(updatePending, false);

    ["KPLIB_persistence_event_load", KPLIB_fnc_resources_load] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_save", KPLIB_fnc_resources_save] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_loaded", KPLIB_fnc_resources_start] call CBA_fnc_addEventHandler;

    ["KPLIB_resources_event_storageChanged", {
        if !(missionNamespace getVariable ["KPLIB_saveLoaded", false]) exitWith {};

        params [
            ["_storage", objNull, [objNull]]
        ];

        if (isNull _storage) exitWith {
            [] call KPLIB_fnc_resources_updateProduction;
        };

        if ((_storage getVariable ["KPLIB_storage_type", -1]) isEqualTo STORAGE_TYPE_FOB) exitWith {
            [getPosATL _storage] call KPLIB_fnc_resources_requestUpdate;
        };

        [] call KPLIB_fnc_resources_updateProduction;
    }] call CBA_fnc_addEventHandler;

    {
        [_x, {[] call KPLIB_fnc_resources_requestUpdate;}] call CBA_fnc_addEventHandler;
    } forEach [
        "KPLIB_campaign_event_sectorCaptured",
        "KPLIB_campaign_event_sectorLost"
    ];

    ["EntityKilled", {
        params ["_object"];

        [_object] call KPLIB_fnc_resources_handleObjectRemoved;
    }] call KPLIB_fnc_core_addMissionEventHandler;
    ["EntityDeleted", {
        params ["_object"];

        [_object] call KPLIB_fnc_resources_handleObjectRemoved;
    }] call KPLIB_fnc_core_addMissionEventHandler;

    ["KPLIB_fob_event_built", KPLIB_fnc_resources_scheduleStartCrates] call CBA_fnc_addEventHandler;
    ["KPLIB_fob_event_built", KPLIB_fnc_resources_refresh] call CBA_fnc_addEventHandler;
    ["KPLIB_fob_event_removed", KPLIB_fnc_resources_refresh] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_sectorActivated", KPLIB_fnc_resources_spawnSectorCrates] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_sectorCaptured", KPLIB_fnc_resources_addProductionSite] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_sectorLost", KPLIB_fnc_resources_removeProductionSite] call CBA_fnc_addEventHandler;

    ["KPLIB_resources_event_productionChangeRequested", KPLIB_fnc_resources_changeProduction] call CBA_fnc_addEventHandler;
    ["KPLIB_resources_event_facilityRequested", KPLIB_fnc_resources_buildFacility] call CBA_fnc_addEventHandler;
};

["KPLIB_resources_event_crateLooseChanged", KPLIB_fnc_resources_applyCrateLoose] call CBA_fnc_addEventHandler;

if (hasInterface) then {
    ["KPLIB_core_event_playerReady", {[] call KPLIB_fnc_resources_updateSiteMarkers;}] call CBA_fnc_addEventHandler;
    ["KPLIB_resources_event_productionChanged", KPLIB_fnc_resources_updateSiteMarkers] call CBA_fnc_addEventHandler;
    ["KPLIB_resources_event_productionChanged", {[] call KPLIB_fnc_resources_updateProductionDialog;}] call CBA_fnc_addEventHandler;
};

["Module initialized", "RESOURCES"] call KPLIB_fnc_core_log;
