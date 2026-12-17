/*
    File: fn_fob_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the replicated FOB state on the server and registers the module's event handlers.
        Runs on every machine before mission objects are initialized.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

UPGRADE_TYPES = createHashMap;
UPGRADE_CLASSES = createHashMap;

["recycling", "KPLIB_b_logiStation", "STR_RECYCLE_BUILDING"] call KPLIB_fnc_fob_registerUpgrade;
["airControl", "KPLIB_b_airControl", "STR_HELI_BUILDING"] call KPLIB_fnc_fob_registerUpgrade;

["KPLIB_core_event_presetsLoaded", {[] call KPLIB_fnc_fob_initUpgrades;}] call CBA_fnc_addEventHandler;
["KPLIB_core_event_configLoaded", {
    KPLIB_upgradeBuildings append ((keys UPGRADE_CLASSES) - KPLIB_upgradeBuildings);
}] call CBA_fnc_addEventHandler;

if (isServer) then {
    KPLIB_fobLogic = [true] call CBA_fnc_createNamespace;
    publicVariable "KPLIB_fobLogic";

    PSVAR(fobs, []);
    SVAR(placement, []);
    PSVAR(placementActive, false);
    SVAR(placementId, 0);
    PSVAR(attacks, []);
    PSVAR(upgrades, []);
    SVAR(upgradesByFob, createHashMap);
    SVAR(sites, []);
    SVAR(clearances, createHashMap);
    SVAR(savedClasses, createHashMap);
    SVAR(placedObjects, []);

    ["KPLIB_persistence_event_load", KPLIB_fnc_fob_load] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_save", KPLIB_fnc_fob_save] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_loaded", KPLIB_fnc_fob_start] call CBA_fnc_addEventHandler;

    ["KPLIB_fob_event_placementEnded", KPLIB_fnc_fob_endPlacement] call CBA_fnc_addEventHandler;
    ["KPLIB_build_event_fobCreated", KPLIB_fnc_fob_confirmPlacement] call CBA_fnc_addEventHandler;

    {
        [_x, {
            if (GVAR(placement) isEqualTo []) exitWith {};

            params [
                ["_entity", objNull, [objNull]]
            ];

            GVAR(placement) params ["_owner", "_source", "_id"];

            if (_entity in [_owner, _source]) then {
                [_owner, _id] call KPLIB_fnc_fob_endPlacement;
            };
        }] call KPLIB_fnc_core_addMissionEventHandler;
    } forEach ["HandleDisconnect", "EntityKilled", "EntityDeleted"];

    ["KPLIB_fob_event_repackageRequested", KPLIB_fnc_fob_repackage] call CBA_fnc_addEventHandler;
    ["KPLIB_fob_event_objectPlaced", KPLIB_fnc_fob_trackObject] call CBA_fnc_addEventHandler;
    ["KPLIB_build_event_itemBuilt", {[_this] call KPLIB_fnc_fob_trackObject;}] call CBA_fnc_addEventHandler;
    ["KPLIB_fob_event_clearanceRequested", {
        params [
            ["_position", [0, 0, 0], [[]], [2, 3]],
            ["_radius", 0, [0]]
        ];

        if (_position in PGVAR(fobs, []) && {_radius <= KPLIB_range_fob}) then {
            [_position, _radius] call KPLIB_fnc_fob_addClearance;
        };
    }] call CBA_fnc_addEventHandler;
};

if (hasInterface) then {
    ["KPLIB_core_event_playerReady", {[] call KPLIB_fnc_fob_initMarkers;}] call CBA_fnc_addEventHandler;
    ["KPLIB_fob_event_repackaged", {hint localize "STR_FOB_REPACKAGE_HINT";}] call CBA_fnc_addEventHandler;

    {
        _x params ["_event", "_notification"];

        [_event, {
            params [
                "",
                ["_name", "", [""]]
            ];

            [_thisArgs, [_name]] call BIS_fnc_showNotification;
        }, _notification] call CBA_fnc_addEventHandlerArgs;
    } forEach [
        ["KPLIB_fob_event_built", "lib_fob_built"],
        ["KPLIB_fob_event_attacked", "lib_fob_attacked"],
        ["KPLIB_fob_event_lost", "lib_fob_lost"],
        ["KPLIB_fob_event_defended", "lib_fob_safe"]
    ];
};

["Module initialized", "FOB"] call KPLIB_fnc_core_log;
