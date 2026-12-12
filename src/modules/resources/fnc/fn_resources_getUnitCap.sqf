/*
    File: fn_resources_getUnitCap.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the unit cap of the player side, which is half the infantry cap limited by KPLIB_cap_playerSide.

    Parameter(s):
        None

    Returns:
        Unit cap [NUMBER]
*/

#include "..\defines.hpp"

(round (PGVAR(infantryCap, 0) / 2)) min KPLIB_cap_playerSide
