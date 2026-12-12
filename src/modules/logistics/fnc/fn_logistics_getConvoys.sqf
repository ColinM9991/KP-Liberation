/*
    File: fn_logistics_getConvoys.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the logistic convoys.

    Parameter(s):
        None

    Returns:
        Convoys as [name, trucks, position A, position B, cargo from A, cargo from B, loaded cargo, status, minutes left, flag] [ARRAY]
*/

#include "..\defines.hpp"

PGVAR(convoys, [])
