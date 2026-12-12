/*
    File: fn_persistence_refreshAdmin.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows which save is exported to the local profile in the campaign save dialog.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay PERSISTENCE_ADMIN_IDD;

if (isNull _display) exitWith {};

(profileNamespace getVariable [EXPORT_PROFILE_KEY, []]) params [["_save", "", [""]], ["_world", "", [""]], ["_exportedAt", "", [""]]];

(_display displayCtrl PERSISTENCE_ADMIN_INFO_IDC) ctrlSetText ([
    localize "STR_PERSISTENCE_ADMIN_NO_EXPORT",
    format [localize "STR_PERSISTENCE_ADMIN_EXPORTED_AT", _world, _exportedAt]
] select (_save isNotEqualTo ""));
