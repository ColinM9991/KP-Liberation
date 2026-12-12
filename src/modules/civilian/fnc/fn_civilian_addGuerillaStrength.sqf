/*
    File: fn_civilian_addGuerillaStrength.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Changes the strength of the guerilla forces on the server.

    Parameter(s):
        _amount - Strength to add, negative to take away [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_amount", 0, [0]]
];

if (!isServer) exitWith {};

private _strength = (PGVAR(guerillaStrength, 0) + _amount) max 0;

PSVAR(guerillaStrength, _strength);
