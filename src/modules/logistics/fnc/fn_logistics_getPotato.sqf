/*
    File: fn_logistics_getPotato.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the current Potato 01, the helicopter that respawns at the start base.

    Parameter(s):
        None

    Returns:
        Potato 01, objNull before it spawned [OBJECT]
*/

#include "..\defines.hpp"

PGVAR(potato, objNull)
