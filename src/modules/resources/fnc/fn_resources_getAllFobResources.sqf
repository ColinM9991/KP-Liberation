/*
    File: fn_resources_getAllFobResources.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the stored resources and buildings of every FOB. The result must not be modified.

    Parameter(s):
        None

    Returns:
        Entries of [position, supplies, ammo, fuel, hasAirControl, hasLogisticStation] [ARRAY]
*/

#include "..\defines.hpp"

PGVAR(fobResources, [])
