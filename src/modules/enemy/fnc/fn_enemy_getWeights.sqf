/*
    File: fn_enemy_getWeights.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns how much the enemy has suffered from infantry, armour and aircraft. The weights steer
        what the enemy fields against the players.

    Parameter(s):
        None

    Returns:
        Infantry, armour and air weight [ARRAY]
*/

#include "..\defines.hpp"

+PGVAR(weights, WEIGHTS_DEFAULT)
