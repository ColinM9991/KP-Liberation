/*
    File: fn_civilian_getGuerillaGroupSize.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns how many fighters a guerilla group has: a base size that grows with the civilian reputation
        and the guerilla strength.

    Parameter(s):
        None

    Returns:
        Number of fighters [NUMBER]
*/

#include "..\defines.hpp"


GUERILLA_BASE_SIZE
+ (round (random ([] call KPLIB_fnc_civilian_getReputationTier)))
+ (round (random ([] call KPLIB_fnc_civilian_getResistanceTier)))
