/*
    File: fn_fob_handleStartBoxRemoved.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Replaces the start base FOB box or truck a short time after it was destroyed or deleted.

    Parameter(s):
        _object - Destroyed or deleted object [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]]
];

if (isNull _object || {_object isNotEqualTo (KPLIB_fobLogic getVariable ["startBox", objNull])}) exitWith {};

SVAR(startBox, objNull);
[KPLIB_fnc_fob_spawnBox, [], BOX_RESPAWN_DELAY] call CBA_fnc_waitAndExecute;
