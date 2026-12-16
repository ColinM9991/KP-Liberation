/*
    File: fn_build_isVehicleAllowed.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2022-07-28
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks the air control upgrade and remaining aircraft slots at the requested FOB.

    Parameter(s):
        _className - Vehicle class [STRING, defaults to ""]
        _pendingHelis - Helicopters in the cart [NUMBER, defaults to 0]
        _pendingPlanes - Planes in the cart [NUMBER, defaults to 0]
        _fob - FOB position [ARRAY, defaults to []]

    Returns:
        True if the vehicle can be built [BOOL]
*/

params [
    ["_className", "", [""]],
    ["_pendingHelis", 0, [0]],
    ["_pendingPlanes", 0, [0]],
    ["_fob", [], [[]]]
];

if !(_className in KPLIB_airSlots || {_className in KPLIB_b_air_classes}) exitWith {true};
if ([_className] call KPLIB_fnc_core_isClassUAV) exitWith {true};

([_fob] call KPLIB_fnc_resources_getFobResources) params ["", "", "", "", "_hasAirControl"];

if (!_hasAirControl) exitWith {false};

switch (true) do {
    case (_className isKindOf "Plane"): {
        ([] call KPLIB_fnc_resources_getPlaneCount) + _pendingPlanes < ([] call KPLIB_fnc_resources_getPlaneSlots)
    };
    case (_className isKindOf "Helicopter"): {
        ([] call KPLIB_fnc_resources_getHeliCount) + _pendingHelis < ([] call KPLIB_fnc_resources_getHeliSlots)
    };
    default {true};
}
