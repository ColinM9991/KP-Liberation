/*
    File: fn_fob_getAttacks.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the FOBs under attack and the mission time at which each one will be lost.

    Parameter(s):
        None

    Returns:
        Attacks as [position, end time] [ARRAY]
*/

#include "..\defines.hpp"

PGVAR(attacks, [])
