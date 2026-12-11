/*
    File: fn_enemy_spawnSquad.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns an infantry squad at a free spot near a sector. The squad is cut down by the strength
        factor.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]
        _classes - Unit classes of the squad [ARRAY, defaults to []]

    Returns:
        Group, grpNull when it could not be placed [GROUP]
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]],
    ["_classes", [], [[]]]
];

if (_sector isEqualTo "") exitWith {grpNull};

private _center = (markerPos _sector) getPos [random 100, random 360];
private _spawnPosition = [];

for "_attempt" from 1 to SQUAD_SPAWN_ATTEMPTS do {
    _spawnPosition = (_center getPos [random 50, random 360]) findEmptyPosition [5, 100, "B_Heli_Light_01_F"];

    if (_spawnPosition isNotEqualTo []) exitWith {};
};

if (_spawnPosition isEqualTo []) exitWith {
    [format ["Couldn't find infantry spawn position for sector %1", _sector], "WARNING"] call KPLIB_fnc_core_log;
    grpNull
};

private _group = createGroup [KPLIB_side_enemy, true];

{
    [_x, _spawnPosition, _group] call KPLIB_fnc_core_createManagedUnit;
} forEach (_classes select [0, round ((count _classes) * ([] call KPLIB_fnc_enemy_getStrengthFactor))]);

_group
