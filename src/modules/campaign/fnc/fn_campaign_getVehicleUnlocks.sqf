/*
    File: fn_campaign_getVehicleUnlocks.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets which military sector unlocks which vehicle of the player preset.

    Parameter(s):
        None

    Returns:
        Unlocks as [vehicle classname, sector marker] pairs [ARRAY]
*/

#include "..\defines.hpp"

PGVAR(vehicleUnlocks, [])
