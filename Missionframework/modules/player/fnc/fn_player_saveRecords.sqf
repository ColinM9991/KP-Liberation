/*
    File: fn_player_saveRecords.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_save handler. Refreshes the persistence record of every player who is online
        and stores all records.

    Parameter(s):
        _data - Save data by key [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

if (KPLIB_param_playerPersistence <= 0) exitWith {};

{
    [_x, getPlayerUID _x] call KPLIB_fnc_player_saveRecord;
} forEach (allPlayers select {!(_x isKindOf "HeadlessClient_F")});

private _records = GVAR(records);

_data set ["players", (keys _records) apply {[_x, _records get _x]}];
