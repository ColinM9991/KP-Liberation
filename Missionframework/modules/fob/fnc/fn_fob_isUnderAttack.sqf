/*
    File: fn_fob_isUnderAttack.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks if a FOB is under attack.

    Parameter(s):
        _position - Position of the FOB [ARRAY, defaults to [0, 0, 0]]

    Returns:
        True if the FOB is under attack [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

(PGVAR(attacks, []) findIf {(_x select 0) isEqualTo _position}) isNotEqualTo -1
