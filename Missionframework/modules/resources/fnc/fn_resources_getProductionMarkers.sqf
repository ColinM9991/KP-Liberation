/*
    File: fn_resources_getProductionMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the facilities of every factory. The result must not be modified.

    Parameter(s):
        None

    Returns:
        Entries of [sector, supplies, ammo, fuel, name] [ARRAY]
*/

#include "..\defines.hpp"

PGVAR(productionMarkers, [])
