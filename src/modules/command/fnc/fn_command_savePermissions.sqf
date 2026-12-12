/*
    File: fn_command_savePermissions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends the permissions edited in the open permissions dialog to the server and closes the dialog.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay PERMISSIONS_IDD;
private _permissions = values (_display getVariable ["KPLIB_command_permissions", createHashMap]);

["KPLIB_command_event_permissionsChangeRequested", [_permissions, player]] call CBA_fnc_serverEvent;

closeDialog 0;
