/*
    File: fn_civilian_spawnSectorCivilians.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns the civilians that wander around an activated sector.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]

    Returns:
        Spawned civilians [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

private _center = markerPos _sector;
private _amount = round ((SECTOR_CIVILIANS_MIN + floor (random SECTOR_CIVILIANS_RANDOM)) * KPLIB_param_civActivity);
private _spread = SECTOR_CIVILIANS_SPREAD;

if (_sector in KPLIB_sectors_capital) then {
    _amount = _amount + SECTOR_CIVILIANS_CAPITAL_BONUS;
    _spread = _spread * SECTOR_CIVILIANS_CAPITAL_SPREAD;
};

private _civilians = [];

for "_index" from 1 to (_amount * (sqrt KPLIB_param_unitcap)) do {
    private _group = createGroup [KPLIB_side_civilian, true];
    private _position = _center vectorAdd [_spread - random (2 * _spread), _spread - random (2 * _spread), 0];

    _civilians pushBack ([selectRandom KPLIB_c_units, _position, _group] call KPLIB_fnc_core_createManagedUnit);

    [_group] call KPLIB_fnc_civilian_addWanderWaypoints;
};

_civilians
