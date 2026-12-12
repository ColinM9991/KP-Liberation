/*
    File: fn_logistics_registerPotato.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Makes a helicopter the current Potato 01: empties its cargo, marks it as an ACE medical vehicle
        and publishes it.

    Parameter(s):
        _potato - Helicopter [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_potato", objNull, [objNull]]
];

[_potato] call KPLIB_fnc_core_clearCargo;
_potato setVariable ["ace_medical_isMedicalVehicle", true, true];

PSVAR(potato, _potato);
