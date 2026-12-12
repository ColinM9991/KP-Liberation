/*
    File: fn_enemy_isSighted.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether the enemy saw players near a position a short while ago.

    Parameter(s):
        _position - Position to check [ARRAY, defaults to [0, 0, 0]]
        _range - Distance in metres [NUMBER, defaults to 500]

    Returns:
        Players were seen there [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_range", KNOWLEDGE_CELL, [0]]
];

((values GVAR(sightings)) findIf {((_x select 1) distance2D _position) < _range}) > -1
