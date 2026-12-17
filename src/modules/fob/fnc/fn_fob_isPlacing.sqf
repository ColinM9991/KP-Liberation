/*
    File: fn_fob_isPlacing.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-17
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks whether a player is placing a FOB.

    Parameter(s):
        None

    Returns:
        True while FOB placement is reserved [BOOL]
*/

#include "..\defines.hpp"

PGVAR(placementActive, false)
