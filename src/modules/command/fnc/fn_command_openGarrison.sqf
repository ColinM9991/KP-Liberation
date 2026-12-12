/*
    File: fn_command_openGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the garrison dialog of the held sector the player stands in.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if !(createDialog "KPLIB_command_garrison") exitWith {};

[] call KPLIB_fnc_command_refreshGarrison;
