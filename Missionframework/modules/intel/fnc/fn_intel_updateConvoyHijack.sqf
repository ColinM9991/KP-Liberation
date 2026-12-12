/*
    File: fn_intel_updateConvoyHijack.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Per frame handler of the supply convoy raid. Follows the convoy on the map and ends the mission when it is beaten or gets through.

    Parameter(s):
        _arguments - Profile of the convoy and its destination [ARRAY]
        _handle - Handle of the per frame handler [NUMBER]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params ["_arguments", "_handle"];
_arguments params ["_profile", "_destination"];

GVAR(convoy) params [["_current", locationNull], ["_isBeaten", false]];

if (!([MISSION_CONVOY] call KPLIB_fnc_intel_isTaskRunning) || {_current isNotEqualTo _profile}) exitWith {
    deleteMarker CONVOY_MARKER;
    [_handle] call CBA_fnc_removePerFrameHandler;
};

if (_isBeaten) exitWith {
    deleteMarker CONVOY_MARKER;
    [_handle] call CBA_fnc_removePerFrameHandler;
    SVAR(convoy, []);

    [KPLIB_fnc_intel_finishMission, [
        MISSION_CONVOY,
        "lib_secondary_convoy_destroyed",
        [["readinessScale", CONVOY_READINESS_FACTOR], ["enemyBudget", -CONVOY_BUDGET_DRAIN]]
    ], CONVOY_END_DELAY] call CBA_fnc_waitAndExecute;
};

if !([_profile] call KPLIB_fnc_profile_exists) exitWith {};

private _position = [_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get;

CONVOY_MARKER setMarkerPos _position;

if (_position distance2D _destination > ROUTE_ARRIVAL_RANGE) exitWith {};

if !([_profile, "isReal", false] call KPLIB_fnc_profile_get) then {
    [_profile] call KPLIB_fnc_profile_remove;
};

deleteMarker CONVOY_MARKER;
[_handle] call CBA_fnc_removePerFrameHandler;
SVAR(convoy, []);
["KPLIB_intel_event_warningIssued", ["STR_SECONDARY_CONVOY_ESCAPED", []]] call CBA_fnc_globalEvent;
[MISSION_CONVOY] call KPLIB_fnc_intel_finishMission;
