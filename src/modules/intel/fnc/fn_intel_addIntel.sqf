/*
    File: fn_intel_addIntel.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Changes the intel of the players on the server.

    Parameter(s):
        _amount - Intel to add, negative to spend [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_amount", 0, [0]]
];

if (!isServer) exitWith {};

private _intel = PGVAR(intel, 0) + _amount;

PSVAR(intel, _intel);
