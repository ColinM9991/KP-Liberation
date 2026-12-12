/*
    File: fn_intel_addPrisoner.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_enemy_event_unitSurrendered handler on the server. Follows a surrendered soldier, so
        players who capture him and bring him to a FOB are paid in intel. Starts the prisoner state
        machine on first use.

    Parameter(s):
        _unit - Surrendered soldier [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]]
];

if (!alive _unit) exitWith {};

GVAR(prisoners) pushBack _unit;

if (isNil {GVAR(prisonerMachine)}) then {
    SVAR(prisonerMachine, [] call KPLIB_fnc_intel_createPrisonerMachine);
};
