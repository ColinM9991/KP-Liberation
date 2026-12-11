/*
    File: fn_enemy_getAdaptiveVehicle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Picks an army vehicle class that fits the readiness: light vehicles while it is low.

    Parameter(s):
        None

    Returns:
        Vehicle class [STRING]
*/

#include "..\defines.hpp"

selectRandom ([KPLIB_o_armyVehicles, KPLIB_o_armyVehiclesLight] select (PGVAR(readiness, 0) < 40))
