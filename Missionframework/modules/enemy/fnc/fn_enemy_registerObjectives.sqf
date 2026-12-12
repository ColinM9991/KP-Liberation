/*
    File: fn_enemy_registerObjectives.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Registers the sector objectives the enemy provides: a radio set, an officer and an artillery piece.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

["comms", createHashMapFromArray [
    ["title", "STR_OBJECTIVE_COMMS"],
    ["description", "STR_OBJECTIVE_COMMS_TASK"],
    ["taskType", "radio"],
    ["sectorTypes", ["military", "tower", "capital"]],
    ["canHold", true],
    ["create", {
        params ["", "_spot"];

        private _radio = createVehicle [OBJECTIVE_COMMS_CLASS, _spot, [], 0, "CAN_COLLIDE"];

        _radio setDir (random 360);
        _radio setPosATL _spot;

        _radio
    }]
]] call KPLIB_fnc_campaign_registerObjective;

["officer", createHashMapFromArray [
    ["title", "STR_OBJECTIVE_OFFICER"],
    ["description", "STR_OBJECTIVE_OFFICER_TASK"],
    ["taskType", "kill"],
    ["sectorTypes", ["city", "military", "capital"]],
    ["create", {
        params ["", "_spot"];

        private _group = createGroup [KPLIB_side_enemy, true];
        private _officer = [KPLIB_o_officer, _spot, _group, "CAPTAIN"] call KPLIB_fnc_core_createManagedUnit;

        _officer setPosATL _spot;
        _officer disableAI "PATH";

        _officer
    }],
    ["isOpen", {
        params ["_officer"];

        alive _officer && {!captive _officer}
    }]
]] call KPLIB_fnc_campaign_registerObjective;

["artillery", createHashMapFromArray [
    ["title", "STR_OBJECTIVE_ARTILLERY"],
    ["description", "STR_OBJECTIVE_ARTILLERY_TASK"],
    ["taskType", "destroy"],
    ["sectorTypes", ["capital"]],
    ["outdoors", true],
    ["create", {
        params ["", "_spot"];

        private _gun = createVehicle [missionNamespace getVariable ["KPLIB_o_staticMortar", OBJECTIVE_ARTILLERY_DEFAULT], _spot, [], 0, "NONE"];
        private _group = createGroup [KPLIB_side_enemy, true];
        private _gunner = [KPLIB_o_rifleman, _spot, _group] call KPLIB_fnc_core_createManagedUnit;

        _gunner moveInGunner _gun;
        [_group] call KPLIB_fnc_core_offloadGroup;

        _gun
    }],
    ["isOpen", {
        params ["_gun"];

        alive _gun && {alive (gunner _gun)}
    }]
]] call KPLIB_fnc_campaign_registerObjective;
