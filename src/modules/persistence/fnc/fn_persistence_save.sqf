/*
    File: fn_persistence_save.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Collects the save data of every module and writes it.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (canSuspend) exitWith {
    [KPLIB_fnc_persistence_save, _this] call CBA_fnc_directCall;
};

if (!isServer || {KPLIB_endgame == 1} || {GVAR(isLocked)}) exitWith {};

if (!KPLIB_init) exitWith {
    ["Framework is not initialized, skipping save", "SAVE"] call KPLIB_fnc_core_log;
};

private _data = createHashMapFromArray [["dateTime", date]];
["KPLIB_persistence_event_save", [_data]] call CBA_fnc_localEvent;

[_data] call KPLIB_fnc_persistence_write;
