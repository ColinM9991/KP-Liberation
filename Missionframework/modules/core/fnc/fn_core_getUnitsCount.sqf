/*
    File: fn_core_getUnitsCount.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Counts the units of a side within a radius of a position, including vehicle crews. Captives and anything above UNIT_COUNT_MAX_ALTITUDE are ignored.

    Parameter(s):
        _pos - Position to count around [ARRAY, defaults to [0, 0, 0]]
        _radius - Radius to count within [NUMBER, defaults to 100]
        _side - Side to count [SIDE, defaults to KPLIB_side_player]

    Returns:
        Number of units [NUMBER]
*/

#include "..\defines.hpp"

params [
    ["_pos", [0, 0, 0], [[]], [2, 3]],
    ["_radius", 100, [0]],
    ["_side", KPLIB_side_player, [sideEmpty]]
];

private _infantry = (_pos nearEntities ["Man", _radius]) select {
    !(captive _x) && {(getPos _x select 2) < UNIT_COUNT_MAX_ALTITUDE}
};

private _crewedVehicles = (_pos nearEntities [["Car", "Tank", "Air", "Boat"], _radius]) select {
    (getPos _x select 2) < UNIT_COUNT_MAX_ALTITUDE && {(crew _x) isNotEqualTo []}
};

private _count = _side countSide _infantry;

{
    _count = _count + (_side countSide (crew _x));
} forEach _crewedVehicles;

_count
