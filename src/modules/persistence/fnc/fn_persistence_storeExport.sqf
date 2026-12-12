/*
    File: fn_persistence_storeExport.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_exported handler on clients. Keeps the received save in the local profile.

    Parameter(s):
        _save - Save data as text [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_save", "", [""]]
];

if (_save isEqualTo "") exitWith {
    [localize "STR_PERSISTENCE_ADMIN_NOTHING_SAVED"] call CBA_fnc_notify;
};

systemTime params ["_year", "_month", "_day", "_hour", "_minute"];
private _exportedAt = format ["%1-%2-%3 %4:%5", _year, [_month, 2] call CBA_fnc_formatNumber, [_day, 2] call CBA_fnc_formatNumber, [_hour, 2] call CBA_fnc_formatNumber, [_minute, 2] call CBA_fnc_formatNumber];

profileNamespace setVariable [EXPORT_PROFILE_KEY, [_save, worldName, _exportedAt]];
saveProfileNamespace;

[localize "STR_PERSISTENCE_ADMIN_EXPORTED"] call CBA_fnc_notify;
[] call KPLIB_fnc_persistence_refreshAdmin;
