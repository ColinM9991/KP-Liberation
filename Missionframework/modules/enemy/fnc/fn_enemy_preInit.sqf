/*
    File: fn_enemy_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the local enemy state and registers the module's event handlers.
        The server reacts to the campaign events, the server and the headless clients spawn and remove garrisons.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

KPLIB_enemyLogic = createHashMap;

SVAR(garrisons, createHashMap);

if (isServer) then {
    ["KPLIB_campaign_event_sectorActivated", KPLIB_fnc_enemy_requestGarrison] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_sectorDeactivated", {
        ["KPLIB_enemy_event_garrisonReleased", _this] call CBA_fnc_globalEvent;
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_campaign_event_sectorCaptured", KPLIB_fnc_enemy_reactToCapture] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_sectorLost", {
        ["KPLIB_ResetBattleGroups"] call CBA_fnc_localEvent;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_sectorDefended", {
        params [["_marker", "", [""]]];

        [markerPos _marker, KPLIB_range_sectorCapture * DEFENCE_SURRENDER_RADIUS_FACTOR, true] call KPLIB_fnc_enemy_surrenderUnits;
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_fob_event_lost", {
        ["KPLIB_ResetBattleGroups"] call CBA_fnc_localEvent;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_fob_event_defended", {
        params [["_position", [0, 0, 0], [[]]]];

        [_position, KPLIB_range_sectorCapture * DEFENCE_SURRENDER_RADIUS_FACTOR, true] call KPLIB_fnc_enemy_surrenderUnits;
    }] call CBA_fnc_addEventHandler;
};

if (isServer || !hasInterface) then {
    ["KPLIB_enemy_event_garrisonRequested", {
        _this spawn KPLIB_fnc_enemy_spawnGarrison;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_garrisonReleased", KPLIB_fnc_enemy_removeGarrison] call CBA_fnc_addEventHandler;
};

["Module initialized", "ENEMY"] call KPLIB_fnc_core_log;
