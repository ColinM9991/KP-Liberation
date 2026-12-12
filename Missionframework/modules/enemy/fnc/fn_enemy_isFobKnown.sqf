/*
    File: fn_enemy_isFobKnown.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether the enemy commander has found a FOB.

    Parameter(s):
        _position - Position of the FOB [ARRAY, defaults to [0, 0, 0]]

    Returns:
        The enemy knows the FOB [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

(GVAR(knownFobs) findIf {(_x distance2D _position) < KNOWLEDGE_FOB_TOLERANCE}) > -1
