/*
    File: fn_civilian_getReputationTier.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets how strongly the civilians feel about the players, whether they like or hate them.

    Parameter(s):
        None

    Returns:
        Tier between 0 and 3 [NUMBER]
*/

#include "..\defines.hpp"

REPUTATION_MAX_TIER min (floor (abs (PGVAR(reputation, 0) / REPUTATION_TIER_SIZE)))
