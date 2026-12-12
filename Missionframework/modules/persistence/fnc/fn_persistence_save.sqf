/*
    File: fn_persistence_save.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Raises KPLIB_persistence_event_save with an empty hashmap for every module to add its own key, then writes the result to the server profile.
        Runs unscheduled so a save cannot interleave with another save or with game state changes.
        Saved data must stay parseSimpleArray safe: no objects, groups, sides, code or hashmaps.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (canSuspend) exitWith {
    [KPLIB_fnc_persistence_save, _this] call CBA_fnc_directCall;
};

if (!isServer || KPLIB_endgame == 1) exitWith {};

if (!KPLIB_init) exitWith {
    ["Framework is not initialized, skipping save", "SAVE"] call KPLIB_fnc_core_log;
};

private _data = createHashMapFromArray [["dateTime", date]];
["KPLIB_persistence_event_save", [_data]] call CBA_fnc_localEvent;

private _entries = [];
{
    _entries pushBack [_x, _y];
} forEach _data;

profileNamespace setVariable [KPLIB_save_key, str [SAVE_FORMAT_VERSION, KPLIB_version, _entries]];
saveProfileNamespace;
