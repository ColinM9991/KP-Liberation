/*
    File: fn_command_getPermissionColumnWidth.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the width of one permission column in the permissions dialog.

    Parameter(s):
        _types - Registered permissions [ARRAY, defaults to []]

    Returns:
        Column width [NUMBER]
*/

#include "..\defines.hpp"

params [
    ["_types", [], [[]]]
];

((PERMISSIONS_BUTTON_ALL_X - PERMISSIONS_NAME_WIDTH) / ((count _types) max 1)) min PERMISSIONS_COLUMN_WIDTH
