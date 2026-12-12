/*
    File: fn_player_loadRecords.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_load handler. Restores the persistence records of the players and drops
        the ones that are older than the configured age.

    Parameter(s):
        _data - Save data by key [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

private _now = [] call KPLIB_fnc_player_getClockHours;
private _entries = (_data getOrDefault ["players", []]) select {
    _x params ["", ["_record", []]];

    (_now - (_record param [0, 0])) <= KPLIB_param_playerPersistence
};

SVAR(records, createHashMapFromArray _entries);
