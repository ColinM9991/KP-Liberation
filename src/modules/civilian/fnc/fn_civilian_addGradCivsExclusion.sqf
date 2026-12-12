/*
    File: fn_civilian_addGradCivsExclusion.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Keeps the civilians of GRAD Civs out of a square area.

    Parameter(s):
        _position - Centre of the area [ARRAY, defaults to [0, 0, 0]]
        _size - Half the side length of the area in metres [NUMBER, defaults to 150]

    Returns:
        Nothing
*/

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_size", 150, [0]]
];

[[_position, _size, _size, 0, false]] call grad_civs_common_fnc_addExclusionZone;
