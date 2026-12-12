/*
    File: fn_campaign_completeObjective.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks a sector objective and its task as done and tells every module.

    Parameter(s):
        _object - Objective [OBJECT, defaults to objNull]
        _name - Name of the player who dealt with it, "" when unknown [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]],
    ["_name", "", [""]]
];

if (isNull _object || {_object getVariable ["KPLIB_campaign_objectiveDone", false]}) exitWith {};

(_object getVariable ["KPLIB_campaign_objectiveData", ["", ""]]) params ["_marker", "_area"];

private _kind = _object getVariable ["KPLIB_campaign_objectiveKind", ""];
private _sector = GVAR(sectorsByMarker) getOrDefault [_marker, locationNull];

_object setVariable ["KPLIB_campaign_objectiveDone", true];
_object setVariable ["KPLIB_campaign_objective", false, true];
deleteMarker _area;

private _task = _object getVariable ["KPLIB_campaign_objectiveTask", ""];

if (_task isNotEqualTo "") then {
    [_task, "SUCCEEDED", false] call BIS_fnc_taskSetState;
    [{[_this] call BIS_fnc_deleteTask;}, _task, OBJECTIVE_TASK_CLEANUP] call CBA_fnc_waitAndExecute;
};

[
    "KPLIB_campaign_event_objectiveSecured",
    [
        _marker,
        [_sector] call KPLIB_fnc_campaign_countObjectives,
        _name,
        _kind,
        getPosATL _object,
        (GVAR(objectiveKinds) getOrDefault [_kind, createHashMap]) getOrDefault ["title", ""]
    ]
] call CBA_fnc_globalEvent;
