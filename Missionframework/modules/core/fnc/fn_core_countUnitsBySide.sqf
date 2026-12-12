/*
    File: fn_core_countUnitsBySide.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Counts the units of several sides within a radius of a position with one pair of entity
        searches, including vehicle crews. Captives and anything above UNIT_COUNT_MAX_ALTITUDE are ignored.

    Parameter(s):
        _pos - Position to count around [ARRAY, defaults to [0, 0, 0]]
        _radius - Radius to count within [NUMBER, defaults to 100]
        _sides - Sides to count [ARRAY of SIDEs, defaults to [KPLIB_side_player]]

    Returns:
        Number of units per side, in the order of _sides [ARRAY of NUMBERs]
*/

#include "..\defines.hpp"

params [
    ["_pos", [0, 0, 0], [[]], [2, 3]],
    ["_radius", 100, [0]],
    ["_sides", [KPLIB_side_player], [[]]]
];

private _units = (_pos nearEntities ["Man", _radius]) select {
    !(captive _x) && {(getPos _x select 2) < UNIT_COUNT_MAX_ALTITUDE}
};

{
    _units append (crew _x);
} forEach ((_pos nearEntities [["Car", "Tank", "Air", "Boat"], _radius]) select {
    (getPos _x select 2) < UNIT_COUNT_MAX_ALTITUDE
});

_sides apply {_x countSide _units}
