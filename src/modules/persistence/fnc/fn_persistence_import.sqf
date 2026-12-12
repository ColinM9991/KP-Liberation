/*
    File: fn_persistence_import.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_importRequested handler on the server. Replaces the save with one an admin sent and stops saving until the mission restarts.

    Parameter(s):
        _save - Save data as text [STRING, defaults to ""]
        _player - Admin who sent it [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_save", "", [""]],
    ["_player", objNull, [objNull]]
];

if !([_player] call KPLIB_fnc_core_isAdmin) exitWith {
    [format ["Save import from %1 refused", name _player], "SAVE"] call KPLIB_fnc_core_log;
};

private _saveData = parseSimpleArray _save;

if !(_saveData isEqualTypeArray [0, [], []]) exitWith {
    ["KPLIB_persistence_event_importRejected", [], _player] call CBA_fnc_targetEvent;
    [format ["Save import from %1 rejected, the data is not a save", name _player], "SAVE"] call KPLIB_fnc_core_log;
};

SVAR(isLocked, true);

missionProfileNamespace setVariable [KPLIB_save_key, _save];
saveMissionProfileNamespace;

["KPLIB_persistence_event_imported", [name _player]] call CBA_fnc_globalEvent;

[format ["Save imported by %1, saving is stopped until the mission restarts", name _player], "SAVE"] call KPLIB_fnc_core_log;
