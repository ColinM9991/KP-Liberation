/*
    File: fn_logistics_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the replicated logistics state on the server and registers the module's event handlers.
        Runs on every machine before mission objects are initialized.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (isServer) then {
    ["depot", createHashMapFromArray [
        ["title", "STR_OBJECTIVE_DEPOT"],
        ["description", "STR_OBJECTIVE_DEPOT_TASK"],
        ["taskType", "car"],
        ["sectorTypes", ["military", "factory"]],
        ["outdoors", true],
        ["create", {
            params [
                "",
                ["_spot", [0, 0, 0], [[]]]
            ];

            if (KPLIB_o_armyVehiclesLight isEqualTo []) exitWith {objNull};

            private _vehicle = createVehicle [selectRandom KPLIB_o_armyVehiclesLight, _spot, [], 0, "NONE"];

            _vehicle setDir (random 360);

            _vehicle
        }],
        ["isOpen", {
            params [
                ["_vehicle", objNull, [objNull]]
            ];

            alive _vehicle && {!(_vehicle getVariable ["KPLIB_captured", false])}
        }]
    ]] call KPLIB_fnc_campaign_registerObjective;

    KPLIB_logisticsLogic = [true] call CBA_fnc_createNamespace;
    publicVariable "KPLIB_logisticsLogic";

    PSVAR(convoys, []);
    SVAR(ambushActive, false);
    SVAR(potatoRespawning, false);

    ["KPLIB_persistence_event_load", KPLIB_fnc_logistics_load] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_save", KPLIB_fnc_logistics_save] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_loaded", KPLIB_fnc_logistics_start] call CBA_fnc_addEventHandler;

    ["KPLIB_logistics_event_recycleRequested", {
        params [
            ["_object", objNull, [objNull]],
            ["_player", objNull, [objNull]]
        ];

        [_object, _player, false] call KPLIB_fnc_logistics_recycle
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_build_event_removalRequested", {
        params [
            ["_object", objNull, [objNull]],
            ["_player", objNull, [objNull]]
        ];

        [_object, _player, true] call KPLIB_fnc_logistics_recycle
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_logistics_event_vehicleSeized", {
        params [
            ["_vehicle", objNull, [objNull]],
            ["_player", objNull, [objNull]]
        ];

        [_vehicle, _player, "%1 seized a civilian %2 (%3)"] call KPLIB_fnc_logistics_logVehicleTaken;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_logistics_event_vehicleCaptured", {
        params [
            ["_vehicle", objNull, [objNull]],
            ["_player", objNull, [objNull]]
        ];

        [_vehicle, _player, "%1 captured an enemy %2 (%3)"] call KPLIB_fnc_logistics_logVehicleTaken;
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_logistics_event_convoyAddRequested", KPLIB_fnc_logistics_addConvoy] call CBA_fnc_addEventHandler;
    ["KPLIB_logistics_event_convoyRemoveRequested", KPLIB_fnc_logistics_removeConvoy] call CBA_fnc_addEventHandler;
    ["KPLIB_logistics_event_truckBuyRequested", KPLIB_fnc_logistics_buyTruck] call CBA_fnc_addEventHandler;
    ["KPLIB_logistics_event_truckSellRequested", KPLIB_fnc_logistics_sellTruck] call CBA_fnc_addEventHandler;
    ["KPLIB_logistics_event_routeSaveRequested", KPLIB_fnc_logistics_setRoute] call CBA_fnc_addEventHandler;
    ["KPLIB_logistics_event_convoyAbortRequested", KPLIB_fnc_logistics_abortConvoy] call CBA_fnc_addEventHandler;
    ["KPLIB_civilian_event_convoyAmbushEnded", {
        SVAR(ambushActive, false);
    }] call CBA_fnc_addEventHandler;

    ["Helicopter", "RopeAttach", {
        params [
            ["_helicopter", objNull, [objNull]],
            "",
            ["_cargo", objNull, [objNull]]
        ];

        if (owner _helicopter isNotEqualTo owner _cargo) then {
            _cargo setOwner owner _helicopter;
        };
    }] call CBA_fnc_addClassEventHandler;
};

["KPLIB_logistics_event_unflipRequested", KPLIB_fnc_logistics_unflip] call CBA_fnc_addEventHandler;

if (hasInterface) then {
    ["KPLIB_core_event_playerReady", {[] call KPLIB_fnc_logistics_initPlayer;}] call CBA_fnc_addEventHandler;
    ["KPLIB_core_event_playerSpawned", {
        params [
            ["_player", objNull, [objNull]]
        ];

        [_player] call KPLIB_fnc_logistics_addPlayerActions;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_logistics_event_convoysChanged", KPLIB_fnc_logistics_updateConvoyList] call CBA_fnc_addEventHandler;
};

["Module initialized", "LOGISTICS"] call KPLIB_fnc_core_log;
