/*
    File: fn_core_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Declares core module state, detects ACE and registers the mission settings. Runs on every machine before mission objects are initialized.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

KPLIB_coreLogic = createHashMap;

KPLIB_init = false;
KPLIB_endgame = 0;
KPLIB_respawn_marker = "respawn";
KPLIB_version = [0, 96, 8];

enableSaving [false, false];

SVAR(objectInitsCache, createHashMap);
SVAR(attackMarkerCounts, createHashMap);
SVAR(attackSlotOwner, locationNull);
SVAR(attackSlotFreeTime, 0);
SVAR(discordState, "");
SVAR(workLists, []);
SVAR(workHandler, -1);
SVAR(diaryRecords, createHashMap);
SVAR(diaryTexts, createHashMap);
SVAR(playerActions, createHashMap);
SVAR(listIndexes, createHashMap);

KPLIB_ace = isClass (configFile >> "CfgPatches" >> "ace_common");
if (KPLIB_ace) then {["ACE detected. Deactivating resupply script from Liberation.", "CORE"] call KPLIB_fnc_core_log;};

[] call KPLIB_fnc_core_initSettings;

["KPLIB_core_event_animationRequested", {
    params [["_unit", objNull, [objNull]], ["_animation", "", [""]]];

    _unit switchMove _animation;
}] call CBA_fnc_addEventHandler;
["KPLIB_core_event_captiveReleased", KPLIB_fnc_core_releaseCaptive] call CBA_fnc_addEventHandler;
["KPLIB_core_event_captiveSeated", KPLIB_fnc_core_seatCaptive] call CBA_fnc_addEventHandler;

if (hasInterface) then {
    ["KPLIB_core_event_notificationRequested", {
        _this call BIS_fnc_showNotification;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_core_event_playerSpawned", {[] call KPLIB_fnc_core_restoreDiary;}] call CBA_fnc_addEventHandler;
};

if (isServer) then {
    addMissionEventHandler ["EntityKilled", {_this call KPLIB_fnc_core_handleKill;}];

    ["KPLIB_persistence_event_loaded", {[] call KPLIB_fnc_core_startServer;}] call CBA_fnc_addEventHandler;
    ["KPLIB_core_event_logRequested", KPLIB_fnc_core_log] call CBA_fnc_addEventHandler;
};

["CBA_settingsInitialized", {[] call KPLIB_fnc_core_start;}] call CBA_fnc_addEventHandler;

["Module initialized", "CORE"] call KPLIB_fnc_core_log;
