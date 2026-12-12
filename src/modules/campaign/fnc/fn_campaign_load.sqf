/*
    File: fn_campaign_load.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Restores the sectors held by the players and their garrisons from the loaded save data.

    Parameter(s):
        _data - Loaded save data by key [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

private _playerSectors = (_data getOrDefault ["sectorsPlayer", []]) arrayIntersect KPLIB_sectors_all;

[_playerSectors] call KPLIB_fnc_campaign_setPlayerSectors;

private _stats = GVAR(stats);
{
    _x params ["_name", "_value"];

    if (_name in STAT_NAMES) then {
        _stats set [_name, _value];
    };
} forEach (_data getOrDefault ["stats", []]);

private _towers = _data getOrDefault ["sectorTowers", []];
private _journal = _data getOrDefault ["journal", []];
private _session = (_data getOrDefault ["session", 0]) + 1;

SVAR(playtimeStart, CBA_missionTime);
SVAR(towers, createHashMapFromArray _towers);
SVAR(journal, _journal);
SVAR(session, _session);

private _garrisons = (_data getOrDefault ["playerGarrisons", []]) select {(_x select 0) in _playerSectors};

PSVAR(playerGarrisons, _garrisons);

[_data getOrDefault ["vehicleUnlocks", []]] call KPLIB_fnc_campaign_assignVehicleUnlocks;
