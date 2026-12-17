/*
    File: fn_core_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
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

SVAR(missionEvents, createHashMap);

KPLIB_init = false;
KPLIB_endgame = 0;
KPLIB_respawn_marker = "respawn";
KPLIB_version = [0, 96, 8];

enableSaving [false, false];

SVAR(playerFrame, -1);
SVAR(loadFrame, -1);
SVAR(orphanGroups, []);
SVAR(orphanHandler, -1);
SVAR(objectInitsCache, createHashMap);
SVAR(attackMarkerCounts, createHashMap);
SVAR(shownAttacks, createHashMap);
SVAR(attackTimers, createHashMap);
SVAR(attackSlotOwner, locationNull);
SVAR(attackSlotFreeTime, 0);
SVAR(discordState, "");
SVAR(workLists, []);
SVAR(workHandler, -1);
SVAR(diaryRecords, createHashMap);
SVAR(diaryTexts, createHashMap);
SVAR(playerActions, createHashMap);
SVAR(listIndexes, createHashMap);
SVAR(weatherFront, "");
SVAR(weatherHoursLeft, 0);
SVAR(weatherDayTime, 0);
SVAR(fogDay, []);
SVAR(foggy, false);

KPLIB_ace = isClass (configFile >> "CfgPatches" >> "ace_common");
if (KPLIB_ace) then {["ACE detected. Deactivating resupply script from Liberation.", "CORE"] call KPLIB_fnc_core_log;};

[] call KPLIB_fnc_core_initSettings;

["KPLIB_core_event_animationRequested", {
    params [["_unit", objNull, [objNull]], ["_animation", "", [""]]];

    _unit switchMove _animation;
}] call CBA_fnc_addEventHandler;
["KPLIB_core_event_captiveReleased", KPLIB_fnc_core_releaseCaptive] call CBA_fnc_addEventHandler;
["KPLIB_core_event_captiveSeated", KPLIB_fnc_core_seatCaptive] call CBA_fnc_addEventHandler;
["KPLIB_core_event_protectionChanged", KPLIB_fnc_core_protectObject] call CBA_fnc_addEventHandler;
["KPLIB_core_event_ropeAttachChanged", {
    params [["_object", objNull, [objNull]], ["_enabled", true, [true]]];

    _object enableRopeAttach _enabled;
}] call CBA_fnc_addEventHandler;
["KPLIB_core_event_massChangeRequested", {
    params [["_object", objNull, [objNull]], ["_mass", 0, [0]]];

    _object setMass _mass;
}] call CBA_fnc_addEventHandler;
["KPLIB_core_event_fuelChangeRequested", {
    params [["_vehicle", objNull, [objNull]], ["_fuel", 0, [0]]];

    _vehicle setFuel _fuel;
}] call CBA_fnc_addEventHandler;
["KPLIB_core_event_ammoChangeRequested", {
    params [["_vehicle", objNull, [objNull]], ["_ammo", 0, [0]]];

    _vehicle setVehicleAmmo _ammo;
}] call CBA_fnc_addEventHandler;

[] call KPLIB_fnc_core_initGroupCleanup;

if (hasInterface) then {
    ["KPLIB_core_event_notificationRequested", {
        _this call BIS_fnc_showNotification;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_core_event_hintRequested", {
        params [["_key", "", [""]], ["_arguments", [], [[]]]];

        hint format ([localize _key] + _arguments);
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_core_event_playerSpawned", {[] call KPLIB_fnc_core_restoreDiary;}] call CBA_fnc_addEventHandler;
};

if (isServer) then {
    ["EntityKilled", {_this call KPLIB_fnc_core_handleKill;}] call KPLIB_fnc_core_addMissionEventHandler;
    ["HandleDisconnect", {_this call KPLIB_fnc_core_handleHcDisconnect;}] call KPLIB_fnc_core_addMissionEventHandler;

    ["KPLIB_persistence_event_loaded", {[] call KPLIB_fnc_core_startServer;}] call CBA_fnc_addEventHandler;
    ["KPLIB_core_event_logRequested", KPLIB_fnc_core_log] call CBA_fnc_addEventHandler;
};

["CBA_settingsInitialized", {[] call KPLIB_fnc_core_start;}] call CBA_fnc_addEventHandler;

["Module initialized", "CORE"] call KPLIB_fnc_core_log;
