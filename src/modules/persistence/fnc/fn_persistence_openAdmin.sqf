/*
    File: fn_persistence_openAdmin.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the campaign save dialog.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if !(createDialog "KPLIB_persistence_admin") exitWith {};

[] call KPLIB_fnc_persistence_refreshAdmin;
