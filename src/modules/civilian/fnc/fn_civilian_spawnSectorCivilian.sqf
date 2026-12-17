/*
    File: fn_civilian_spawnSectorCivilian.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns one civilian that wanders around an activated sector.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]
        _units - Population of the sector, the civilian is added to it [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]],
    ["_units", [], [[]]]
];

if (KPLIB_c_units isEqualTo []) exitWith {};

private _spread = SECTOR_CIVILIANS_SPREAD;

if (([_sector] call KPLIB_fnc_campaign_getSectorType) isEqualTo "capital") then {
    _spread = _spread * SECTOR_CIVILIANS_CAPITAL_SPREAD;
};

private _group = createGroup [KPLIB_side_civilian, true];
private _position = (markerPos _sector) vectorAdd [_spread - random (2 * _spread), _spread - random (2 * _spread), 0];

_units pushBack ([selectRandom KPLIB_c_units, _position, _group] call KPLIB_fnc_core_createManagedUnit);

[_group] call KPLIB_fnc_civilian_addWanderWaypoints;
