/*
    File: fn_fob_destroy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Destroys the FOB building and the decorative objects around a FOB, each after a short random delay.

    Parameter(s):
        _position - Position of the FOB [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

private _classes = [toLower KPLIB_b_fobBuilding] + KPLIB_b_deco_classes;
private _objects = (_position nearObjects (KPLIB_range_fob * DESTRUCTION_RANGE_FACTOR)) select {
    getObjectType _x >= 8 && {(toLower (typeOf _x)) in _classes}
};

{
    [{_this setDamage 1;}, _x, (random DESTRUCTION_DELAY) + (random DESTRUCTION_DELAY)] call CBA_fnc_waitAndExecute;
} forEach _objects;
