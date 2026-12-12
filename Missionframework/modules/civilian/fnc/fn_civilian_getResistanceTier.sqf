/*
    File: fn_civilian_getResistanceTier.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the equipment tier the guerilla strength gives the resistance.

    Parameter(s):
        None

    Returns:
        Tier between 1 and 3 [NUMBER]
*/

#include "..\defines.hpp"

private _strength = PGVAR(guerillaStrength, 0);

switch (true) do {
    case (_strength >= KPLIB_resistance_tier3): {3};
    case (_strength >= KPLIB_resistance_tier2): {2};
    default {1};
}
