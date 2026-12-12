/*
    File: fn_intel_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets up the intel module: the intel resource and where it comes from (documents, prisoners,
        the informant) and the secondary missions it pays for.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

KPLIB_intelLogic = createHashMap;

SVAR(prisoners, []);
SVAR(searchedSectors, []);
SVAR(actionTargets, createHashMap);
SVAR(missionObjects, []);

if (isServer) then {
    ["KPLIB_persistence_event_load", KPLIB_fnc_intel_load] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_save", KPLIB_fnc_intel_save] call CBA_fnc_addEventHandler;

    ["KPLIB_campaign_event_sectorActivated", {
        [KPLIB_fnc_intel_spawnSectorIntel, _this, SECTOR_INTEL_DELAY] call CBA_fnc_waitAndExecute;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_civilian_event_informantDelivered", KPLIB_fnc_intel_addIntel] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_unitSurrendered", KPLIB_fnc_intel_addPrisoner] call CBA_fnc_addEventHandler;

    ["KPLIB_intel_event_documentTaken", KPLIB_fnc_intel_takeDocument] call CBA_fnc_addEventHandler;
    ["KPLIB_intel_event_missionRequested", KPLIB_fnc_intel_startMission] call CBA_fnc_addEventHandler;
};

["KPLIB_intel_event_prisonerEscaped", KPLIB_fnc_intel_escapePrisoner] call CBA_fnc_addEventHandler;

if (hasInterface) then {
    ["KPLIB_core_event_playerSpawned", KPLIB_fnc_intel_addActions] call CBA_fnc_addEventHandler;
    ["KPLIB_intel_event_missionRefused", {
        params [["_reason", "", [""]]];

        [localize _reason] call KPLIB_fnc_core_showHint;
    }] call CBA_fnc_addEventHandler;
};

["Module initialized", "INTEL"] call KPLIB_fnc_core_log;
