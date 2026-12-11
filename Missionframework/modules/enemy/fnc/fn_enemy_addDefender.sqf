/*
    File: fn_enemy_addDefender.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Makes a unit hold its position until players come close, the unit is hurt or its sector
        falls. Starts the defender state machine of this machine on first use.

    Parameter(s):
        _unit - Unit that holds a position [OBJECT, defaults to objNull]
        _sector - Sector the unit defends, "" for none [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]],
    ["_sector", "", [""]]
];

if (isNull _unit) exitWith {};

_unit setUnitPos "UP";
_unit disableAI "PATH";
_unit setVariable ["KPLIB_enemy_defendedSector", _sector];

GVAR(defenders) pushBack _unit;

if (isNil {GVAR(defenderMachine)}) then {
    SVAR(defenderMachine, [] call KPLIB_fnc_enemy_createDefenderMachine);
};
