/*
    File: fn_isVehicleAllowed.sqf
    Author: ColinM https://github.com/ColinM9991/KP-Liberation
    Date: 2022-07-28
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Determines whether the vehicle can be built based on the type of vehicle.
        Example:
        Ground vehicle, true.
        UAV, true.
        Jet, without the required resources, hangers and air building
        Helicopter, without the required helipads and air building

    Parameter(s):

    Returns:
        Boolean
*/
params[
    ["_className", "", [""]],
    ["_pendingHelis", 0, [0]],
    ["_pendingPlanes", 0, [0]]
];

private _lowerCaseClassName = toLower _className;

// If it's not an aircraft, return true
if (!(_lowerCaseClassName in KPLIB_airSlots) && !(_lowerCaseClassName in KPLIB_b_air_classes)) exitWith { true };

// It's a UAV, return true
if ([_className] call KPLIB_fnc_core_isClassUAV) exitWith { true };

// If it's a plane or helicopter and doesn't have the relevant resource requirements, return false
if (((_className isKindOf "Plane") && ((([] call KPLIB_fnc_resources_getPlaneCount) + _pendingPlanes) >= ([] call KPLIB_fnc_resources_getPlaneSlots)))
    || ((_className isKindOf "Helicopter") && ((([] call KPLIB_fnc_resources_getHeliCount) + _pendingHelis) >= ([] call KPLIB_fnc_resources_getHeliSlots)))) exitWith { false };

// Is there an air vehicle building nearby
([player getVariable ["KPLIB_fobPos", [0, 0, 0]]] call KPLIB_fnc_resources_getFobResources) params ["", "", "", "", ["_hasAirControl", false]];
if (!_hasAirControl || {(player getVariable ["KPLIB_fobName", ""]) isEqualTo ""}) exitWith { false };

true