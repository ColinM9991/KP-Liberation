/*
    File: fn_command_getPermissionTypes.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the registered permissions in the order they were registered.

    Parameter(s):
        None

    Returns:
        [key, header, tooltip, default] for each permission [ARRAY]
*/

KPLIB_command_permissionOrder apply {KPLIB_command_permissionTypes get _x}
