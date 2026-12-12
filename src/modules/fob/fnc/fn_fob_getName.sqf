/*
    File: fn_fob_getName.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the name of the FOB at a position, taken from the military alphabet by the order the FOBs were built in.

    Parameter(s):
        _position - Position of or near the FOB [ARRAY, defaults to [0, 0, 0]]

    Returns:
        FOB name, empty when there is no FOB at the position [STRING]
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

[KPLIB_militaryAlphabet, PGVAR(fobs, []) findIf {(_x distance2D _position) < NAME_RADIUS}, ""] call KPLIB_fnc_core_selectOrDefault
