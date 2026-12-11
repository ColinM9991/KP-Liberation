/*
    File: fn_resources_getUnitCount.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the number of player side units that count against the unit cap.

    Parameter(s):
        None

    Returns:
        Unit count [NUMBER]
*/

#include "..\defines.hpp"

PGVAR(counts, []) param [0, 0]
