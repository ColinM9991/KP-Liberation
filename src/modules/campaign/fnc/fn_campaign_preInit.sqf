/*
    File: fn_campaign_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the replicated campaign state on the server and registers the module's event handlers.
        Runs on every machine before mission objects are initialized.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

["KPLIB_core_event_starting", {[] call KPLIB_fnc_campaign_initSectors;}] call CBA_fnc_addEventHandler;

if (isServer) then {
    KPLIB_campaignLogic = [true] call CBA_fnc_createNamespace;
    publicVariable "KPLIB_campaignLogic";

    SVAR(stats, createHashMap);
    SVAR(playtimeStart, 0);
    SVAR(towers, createHashMap);
    SVAR(journal, []);
    SVAR(objectiveKinds, createHashMap);
    [] call KPLIB_fnc_campaign_registerObjectiveKinds;
    SVAR(session, 1);

    [[]] call KPLIB_fnc_campaign_setPlayerSectors;
    PSVAR(activeSectors, []);
    PSVAR(attacks, []);

    ["KPLIB_persistence_event_load", KPLIB_fnc_campaign_load] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_save", KPLIB_fnc_campaign_save] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_loaded", KPLIB_fnc_campaign_start] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_journalRequested", KPLIB_fnc_campaign_sendJournal] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_objectiveSecureRequested", KPLIB_fnc_campaign_secureObjective] call CBA_fnc_addEventHandler;

    addMissionEventHandler ["EntityKilled", {_this call KPLIB_fnc_campaign_recordKill;}];

    ["KPLIB_core_event_diagnosticsCollected", {
        params ["_entries"];

        _entries pushBack format ["Active Sectors: %1", count PGVAR(activeSectors, [])];
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_campaign_event_garrisonSpawned", {
        params [["_marker", "", [""]]];

        private _sector = GVAR(sectorsByMarker) getOrDefault [_marker, locationNull];
        _sector setVariable ["KPLIB_campaign_garrisoned", true];
    }] call CBA_fnc_addEventHandler;
};

if (hasInterface) then {
    ["KPLIB_core_event_playerReady", {
        [] call KPLIB_fnc_campaign_initMarkers;

        private _lastSession = missionProfileNamespace getVariable [JOURNAL_PROFILE_KEY, 0];

        ["KPLIB_campaign_event_journalRequested", [player, _lastSession]] call CBA_fnc_serverEvent;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_journalReceived", KPLIB_fnc_campaign_receiveJournal] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_journalAdded", KPLIB_fnc_campaign_appendJournal] call CBA_fnc_addEventHandler;
    ["KPLIB_core_event_playerSpawned", KPLIB_fnc_campaign_addObjectiveAction] call CBA_fnc_addEventHandler;

    {
        _x params ["_event", "_key"];

        [_event, {
            params [["_marker", "", [""]], ["_count", 0, [0]], ["_name", "", [""]]];

            [format [localize _thisArgs, markerText _marker, _count, _name]] call CBA_fnc_notify;
        }, _key] call CBA_fnc_addEventHandlerArgs;
    } forEach [
        ["KPLIB_campaign_event_objectivesCreated", "STR_OBJECTIVE_CREATED"],
        ["KPLIB_campaign_event_objectivesPending", "STR_OBJECTIVE_PENDING"]
    ];

    ["KPLIB_campaign_event_objectiveSecured", {
        params [["_marker", "", [""]], ["_count", 0, [0]], ["_name", "", [""]], "", "", ["_title", "", [""]]];

        private _key = ["STR_OBJECTIVE_SECURED", "STR_OBJECTIVE_DONE"] select (_name isEqualTo "");

        [format [localize _key, markerText _marker, _count, _name, localize _title]] call CBA_fnc_notify;
    }] call CBA_fnc_addEventHandler;

    {
        _x params ["_event", "_notification"];

        [_event, {
            params [["_marker", "", [""]]];

            [_thisArgs, [markerText _marker]] call BIS_fnc_showNotification;
            [] call KPLIB_fnc_campaign_updateSectorMarkers;
        }, _notification] call CBA_fnc_addEventHandlerArgs;
    } forEach [
        ["KPLIB_campaign_event_sectorCaptured", "lib_sector_captured"],
        ["KPLIB_campaign_event_sectorAttacked", "lib_sector_attacked"],
        ["KPLIB_campaign_event_sectorLost", "lib_sector_lost"],
        ["KPLIB_campaign_event_sectorDefended", "lib_sector_safe"]
    ];
};

["Module initialized", "CAMPAIGN"] call KPLIB_fnc_core_log;
