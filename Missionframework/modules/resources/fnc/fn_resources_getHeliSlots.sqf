/*
    File: fn_resources_getHeliSlots.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the number of helicopter slots built at the FOBs.

    Parameter(s):
        None

    Returns:
        Helicopter slots [NUMBER]
*/

#include "..\defines.hpp"

PGVAR(aircraftSlots, []) param [0, 0]
