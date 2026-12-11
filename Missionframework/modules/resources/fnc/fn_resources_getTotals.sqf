/*
    File: fn_resources_getTotals.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the resources stored across all FOBs.

    Parameter(s):
        None

    Returns:
        [supplies, ammo, fuel] [ARRAY]
*/

#include "..\defines.hpp"

PGVAR(totals, []) params [["_supplies", 0], ["_ammo", 0], ["_fuel", 0]];

[_supplies, _ammo, _fuel]
