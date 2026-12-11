/*
    File: fn_logistics_getConvoys.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the logistic convoys. Each one is [name, trucks, position A, position B, cargo to take
        from A, cargo to take from B, loaded cargo, status, minutes left, flag].

    Parameter(s):
        None

    Returns:
        Convoy entries [ARRAY]
*/

#include "..\defines.hpp"

PGVAR(convoys, [])
