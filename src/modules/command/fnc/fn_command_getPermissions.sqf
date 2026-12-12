/*
    File: fn_command_getPermissions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the permissions of all known players.

    Parameter(s):
        None

    Returns:
        Permissions as [UID, name, flags] [ARRAY]
*/

#include "..\defines.hpp"

PGVAR(permissions, [])
