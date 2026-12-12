/*
    File: fn_core_getSideUnits.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the living units of a side that count as present on the ground, by the same rule as
        KPLIB_fnc_core_getUnitsCount: captives and anything above UNIT_COUNT_MAX_ALTITUDE are left out.
        Fetch the list once and test it against several areas with inAreaArray.

    Parameter(s):
        _side - Side of the units [SIDE, defaults to KPLIB_side_player]

    Returns:
        Units of the side [ARRAY of OBJECTs]
*/

#include "..\defines.hpp"

params [
    ["_side", KPLIB_side_player, [sideEmpty]]
];

(units _side) select {
    alive _x
    && {side _x isEqualTo _side}
    && {((getPos (vehicle _x)) select 2) < UNIT_COUNT_MAX_ALTITUDE}
}
