/*
    File: fn_campaign_registerObjectiveKinds.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Registers the sector objectives the campaign itself provides.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

["laptop", createHashMapFromArray [
    ["title", "STR_OBJECTIVE_LAPTOP"],
    ["description", "STR_OBJECTIVE_LAPTOP_TASK"],
    ["taskType", "download"],
    ["sectorTypes", ["military"]],
    ["canHold", true],
    ["weight", 2],
    ["create", {
        params ["", "_spot"];

        private _classIndex = OBJECTIVE_LAPTOP_CLASSES findIf {isClass (configFile >> "CfgVehicles" >> _x)};

        if (_classIndex isEqualTo -1) exitWith {objNull};

        private _object = createVehicle [OBJECTIVE_LAPTOP_CLASSES select _classIndex, _spot, [], 0, "CAN_COLLIDE"];

        _object setDir (random 360);
        _object setPosATL _spot;

        _object
    }]
]] call KPLIB_fnc_campaign_registerObjective;
