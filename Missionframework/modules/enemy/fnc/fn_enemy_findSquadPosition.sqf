/*
    File: fn_enemy_findSquadPosition.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Finds a free position near a sector for a garrison squad and stores it in the holder of the squad.
        The holder keeps no position when none is found, so the squad is not spawned.

    Parameter(s):
        _holder - Group and spawn position as [group, position] [ARRAY, defaults to []]
        _sector - Sector marker [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_holder", [], [[]]],
    ["_sector", "", [""]]
];

private _center = (markerPos _sector) getPos [random 100, random 360];
private _spawnPosition = [];

for "_attempt" from 1 to SQUAD_SPAWN_ATTEMPTS do {
    _spawnPosition = (_center getPos [random 50, random 360]) findEmptyPosition [5, 100, "B_Heli_Light_01_F"];

    if (_spawnPosition isNotEqualTo []) exitWith {};
};

if (_spawnPosition isEqualTo []) exitWith {
    [format ["Couldn't find infantry spawn position for sector %1", _sector], "WARNING"] call KPLIB_fnc_core_log;
};

_holder set [1, _spawnPosition];
