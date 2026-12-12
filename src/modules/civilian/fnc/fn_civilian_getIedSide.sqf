/*
    File: fn_civilian_getIedSide.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the side that plants new IEDs: the resistance while it is hostile to the players, otherwise the enemy.

    Parameter(s):
        None

    Returns:
        Side [SIDE]
*/

#include "..\defines.hpp"

[KPLIB_side_enemy, KPLIB_side_resistance] select ((KPLIB_side_resistance getFriend KPLIB_side_player) < IED_HOSTILE_BELOW)
