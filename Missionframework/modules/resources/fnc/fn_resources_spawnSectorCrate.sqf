/*
    File: fn_resources_spawnSectorCrate.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Leaves one resource crate of a random type at a free spot near the centre of a sector.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

private _position = [];

for "_attempt" from 1 to SECTOR_CRATE_ATTEMPTS do {
    _position = ((markerPos _sector) getPos [random 50, random 360]) findEmptyPosition [10, 40, KPLIB_b_crateAmmo];

    if (_position isNotEqualTo []) exitWith {};
};

if (_position isEqualTo []) exitWith {
    [format ["Couldn't find spawn position for resource crate for sector %1", _sector], "WARNING"] call KPLIB_fnc_core_log;
};

[selectRandom KPLIB_crates, 100, _position] call KPLIB_fnc_resources_createCrate;
