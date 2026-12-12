/*
    File: fn_civilian_changeReputation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Changes the civilian reputation on the server and sets the standing of the resistance to match.

    Parameter(s):
        _amount - Reputation to add, negative to take away [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_amount", 0, [0]]
];

if (!isServer) exitWith {};

private _reputation = REPUTATION_MIN max ((PGVAR(reputation, 0) + _amount) min REPUTATION_MAX);

PSVAR(reputation, _reputation);

[] call KPLIB_fnc_civilian_applyReputation;

if (KPLIB_civrep_debug) then {
    [format ["Reputation changed by %1 to %2", _amount, _reputation], "CIVREP"] call KPLIB_fnc_core_log;
};
