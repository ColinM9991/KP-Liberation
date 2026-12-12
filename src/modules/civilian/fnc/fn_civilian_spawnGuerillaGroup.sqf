/*
    File: fn_civilian_spawnGuerillaGroup.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns a group of guerillas, equipped for the current tier of the resistance.

    Parameter(s):
        _position - Position to spawn at [ARRAY, defaults to [0, 0, 0]]
        _amount - Number of guerillas, 0 for a size that depends on reputation and tier [NUMBER, defaults to 0]

    Returns:
        Spawned group [GROUP]
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_amount", 0, [0]]
];

private _tier = [] call KPLIB_fnc_civilian_getResistanceTier;

if (_amount == 0) then {
    _amount = [] call KPLIB_fnc_civilian_getGuerillaGroupSize;
};

private _group = createGroup [KPLIB_side_resistance, true];

for "_member" from 1 to _amount do {
    [_group, _position, _tier] call KPLIB_fnc_civilian_spawnGuerillaUnit;
};

_group
