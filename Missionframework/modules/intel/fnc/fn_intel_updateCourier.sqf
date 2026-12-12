/*
    File: fn_intel_updateCourier.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Per frame handler of the courier intercept mission. Ends it when the courier got through or its documents were not recovered in time.

    Parameter(s):
        _arguments - Profile of the courier and its destination [ARRAY]
        _handle - Handle of the per frame handler [NUMBER]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params ["_arguments", "_handle"];
_arguments params ["_profile", "_destination"];

if !([MISSION_COURIER] call KPLIB_fnc_intel_isTaskRunning) exitWith {
    [_handle] call CBA_fnc_removePerFrameHandler;
};

GVAR(courier) params ["", ["_document", objNull], ["_droppedAt", 0]];

if (!isNull _document) exitWith {
    if (CBA_missionTime - _droppedAt < COURIER_DOCUMENT_TIME) exitWith {};

    deleteVehicle _document;
    [_handle] call CBA_fnc_removePerFrameHandler;
    ["KPLIB_intel_event_warningIssued", ["STR_SECONDARY_COURIER_LOST", []]] call CBA_fnc_globalEvent;
    [MISSION_COURIER] call KPLIB_fnc_intel_finishMission;
};

if !([_profile] call KPLIB_fnc_profile_exists) exitWith {};

if (([_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get) distance2D _destination > ROUTE_ARRIVAL_RANGE) exitWith {};

if !([_profile, "isReal", false] call KPLIB_fnc_profile_get) then {
    [_profile] call KPLIB_fnc_profile_remove;
};

[_handle] call CBA_fnc_removePerFrameHandler;
["KPLIB_intel_event_warningIssued", ["STR_SECONDARY_COURIER_ESCAPED", []]] call CBA_fnc_globalEvent;
[MISSION_COURIER] call KPLIB_fnc_intel_finishMission;
