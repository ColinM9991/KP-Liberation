/*
    File: fn_persistence_requestImport.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends the save exported to the local profile to the server to replace the campaign.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

(profileNamespace getVariable [EXPORT_PROFILE_KEY, []]) params [["_save", "", [""]], ["_world", "", [""]]];

if (_save isEqualTo "") exitWith {
    [localize "STR_PERSISTENCE_ADMIN_NO_EXPORT"] call CBA_fnc_notify;
};

if (_world isNotEqualTo worldName) exitWith {
    [format [localize "STR_PERSISTENCE_ADMIN_WRONG_MAP", _world]] call CBA_fnc_notify;
};

["KPLIB_persistence_event_importRequested", [_save, player]] call CBA_fnc_serverEvent;

closeDialog 0;
