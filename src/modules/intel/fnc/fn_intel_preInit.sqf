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
SVAR(tasks, createHashMap);
SVAR(taskOrder, []);
SVAR(warnings, []);
SVAR(warningCount, 0);
SVAR(courier, []);
SVAR(convoy, []);
SVAR(roadblock, createHashMap);

[MISSION_FOB_HUNT, createHashMapFromArray [
    ["title", "STR_SECONDARY_MISSION0"],
    ["briefing", "STR_SECONDARY_BRIEFING0"],
    ["image", "\a3\ui_f\data\igui\cfg\simpletasks\types\destroy_ca.paa"],
    ["getCost", {KPLIB_secondary_missions_costs select 0}],
    ["getReward", {format [localize "STR_SECONDARY_REWARD_ALERT", round (KPLIB_secondary_objective_impact * 100)]}],
    ["start", KPLIB_fnc_intel_startFobHunt]
]] call KPLIB_fnc_intel_registerTask;
[MISSION_CONVOY, createHashMapFromArray [
    ["title", "STR_SECONDARY_MISSION1"],
    ["briefing", "STR_SECONDARY_BRIEFING1"],
    ["image", "\a3\ui_f\data\igui\cfg\simpletasks\types\truck_ca.paa"],
    ["getCost", {KPLIB_secondary_missions_costs select 1}],
    ["getReward", {format [localize "STR_SECONDARY_REWARD_ALERT", round ((1 - CONVOY_READINESS_FACTOR) * 100)]}],
    ["needsSpawn", false],
    ["start", KPLIB_fnc_intel_startConvoyHijack]
]] call KPLIB_fnc_intel_registerTask;
[MISSION_RESCUE, createHashMapFromArray [
    ["title", "STR_SECONDARY_MISSION2"],
    ["briefing", "STR_SECONDARY_BRIEFING2"],
    ["image", "\a3\ui_f\data\igui\cfg\simpletasks\types\heli_ca.paa"],
    ["getCost", {KPLIB_secondary_missions_costs select 2}],
    ["getReward", {format [localize "STR_SECONDARY_REWARD_RESCUE", RESCUE_INTEL_PER_PILOT]}],
    ["start", KPLIB_fnc_intel_startRescue]
]] call KPLIB_fnc_intel_registerTask;

[MISSION_COURIER, createHashMapFromArray [
    ["title", "STR_SECONDARY_COURIER_TITLE"],
    ["briefing", "STR_SECONDARY_COURIER_BRIEFING"],
    ["image", "\a3\ui_f\data\igui\cfg\simpletasks\types\documents_ca.paa"],
    ["getCost", {COURIER_COST}],
    ["getReward", {format [localize "STR_SECONDARY_REWARD_COURIER", COURIER_INTEL]}],
    ["needsSpawn", false],
    ["start", KPLIB_fnc_intel_startCourier]
]] call KPLIB_fnc_intel_registerTask;

[MISSION_ROADBLOCK, createHashMapFromArray [
    ["title", "STR_SECONDARY_ROADBLOCK_TITLE"],
    ["briefing", "STR_SECONDARY_ROADBLOCK_BRIEFING"],
    ["image", "\a3\ui_f\data\igui\cfg\simpletasks\types\car_ca.paa"],
    ["getCost", {ROADBLOCK_COST}],
    ["getReward", {format [localize "STR_SECONDARY_REWARD_ROADBLOCK", ROADBLOCK_INTEL]}],
    ["needsSpawn", false],
    ["start", KPLIB_fnc_intel_startRoadblock]
]] call KPLIB_fnc_intel_registerTask;

["signals", "KPLIB_b_signals", "STR_FOB_UPGRADE_SIGNALS", "Land_TTowerSmall_1_F", [300, 0, 100]] call KPLIB_fnc_fob_registerUpgrade;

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
    ["KPLIB_enemy_event_operationPlanned", KPLIB_fnc_intel_warnOperation] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_objectiveSecured", {[OBJECTIVE_INTEL] call KPLIB_fnc_intel_addIntel;}] call CBA_fnc_addEventHandler;
    ["KPLIB_civilian_event_iedCleared", {[IED_CLEAR_INTEL] call KPLIB_fnc_intel_addIntel;}] call CBA_fnc_addEventHandler;
    ["KPLIB_intel_event_carSearchRequested", KPLIB_fnc_intel_searchRoadblockCar] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_convoyDestroyed", {
        params [["_profile", locationNull, [locationNull]]];

        if ((GVAR(convoy) param [0, locationNull]) isEqualTo _profile) then {
            private _convoy = [_profile, true];

            SVAR(convoy, _convoy);
        };
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_courierKilled", KPLIB_fnc_intel_dropCourierDocuments] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_installationBuilt", {
        params [["_kind", "", [""]], ["_sector", "", [""]], ["_position", [0, 0, 0], [[]]]];

        if ([] call KPLIB_fnc_intel_canIntercept && {!([_position] call KPLIB_fnc_enemy_isJammed)}) then {
            [_sector] call KPLIB_fnc_enemy_revealInstallation;
        };
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_installationRevealed", KPLIB_fnc_intel_reportInstallation] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_installationDestroyed", {
        (_this + [true]) call KPLIB_fnc_intel_reportInstallation;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_loaded", {
        {
            if (_x select 3) then {
                (_x select [0, 3]) call KPLIB_fnc_intel_markInstallation;
            };
        } forEach ([] call KPLIB_fnc_enemy_getInstallations);
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_fobDiscovered", {
        params [["_position", [0, 0, 0], [[]]]];

        if ([] call KPLIB_fnc_intel_canIntercept) then {
            ["KPLIB_intel_event_warningIssued", ["STR_INTEL_WARNING_FOB_FOUND", [[_position] call KPLIB_fnc_fob_getName]]] call CBA_fnc_globalEvent;
        };
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_operationLaunched", {
        params [["_type", "", [""]], "_target"];

        [_type, _target, true] call KPLIB_fnc_intel_endWarning;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_operationCancelled", {
        params [["_type", "", [""]], "_target"];

        [_type, _target, false] call KPLIB_fnc_intel_endWarning;
    }] call CBA_fnc_addEventHandler;
};

["KPLIB_intel_event_prisonerEscaped", KPLIB_fnc_intel_escapePrisoner] call CBA_fnc_addEventHandler;

if (hasInterface) then {
    ["KPLIB_core_event_playerSpawned", KPLIB_fnc_intel_addActions] call CBA_fnc_addEventHandler;
    ["KPLIB_intel_event_warningIssued", {
        params [["_key", "", [""]], ["_arguments", [], [[]]]];

        [format ([localize _key] + _arguments)] call CBA_fnc_notify;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_intel_event_missionRefused", {
        params [["_reason", "", [""]]];

        [localize _reason] call KPLIB_fnc_core_showHint;
    }] call CBA_fnc_addEventHandler;
};

["Module initialized", "INTEL"] call KPLIB_fnc_core_log;
