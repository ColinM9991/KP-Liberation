/*
    File: fn_persistence_export.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_exportRequested handler on the server. Saves the campaign and sends the save to the admin who asked for it.

    Parameter(s):
        _player - Admin who asked [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_player", objNull, [objNull]]
];

if !([_player] call KPLIB_fnc_core_isAdmin) exitWith {
    [format ["Save export from %1 refused", name _player], "SAVE"] call KPLIB_fnc_core_log;
};

if !(GVAR(isLocked)) then {
    [] call KPLIB_fnc_persistence_save;
};

private _save = missionProfileNamespace getVariable [KPLIB_save_key, ""];

if (_save isEqualTo "") exitWith {
    ["KPLIB_persistence_event_exported", [""], _player] call CBA_fnc_targetEvent;
};

["KPLIB_persistence_event_exported", [_save], _player] call CBA_fnc_targetEvent;

[format ["Save exported to %1", name _player], "SAVE"] call KPLIB_fnc_core_log;
