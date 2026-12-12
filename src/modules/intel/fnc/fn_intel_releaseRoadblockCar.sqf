/*
    File: fn_intel_releaseRoadblockCar.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lets a car at the checkpoint of roadblock duty drive on.

    Parameter(s):
        _car - Car [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_car", objNull, [objNull]]
];

private _group = group (driver _car);

_car setVariable ["KPLIB_intel_roadblockWaiting", false, true];

if (isNull _group) exitWith {};

[_group] call KPLIB_fnc_core_resetWaypoints;
[_group, _car getVariable ["KPLIB_intel_beyond", getPosATL _car], 0, ["MOVE"], ["NORMAL", "CARELESS", "BLUE", 20]] call KPLIB_fnc_core_addWaypoints;
