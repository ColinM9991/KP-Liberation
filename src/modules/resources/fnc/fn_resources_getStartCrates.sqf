/*
    File: fn_resources_getStartCrates.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the resource crates that were dropped at the first FOB of the campaign.

    Parameter(s):
        None

    Returns:
        Start crates, [] before the drop [ARRAY]
*/

#include "..\defines.hpp"

PGVAR(startCrates, [])
