/*
    File: fn_resources_spawnSectorCrates.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_campaign_event_sectorActivated handler on the server. Leaves a few resource crates at
        a city or factory the first time it is activated in a session.

    Parameter(s):
        _sector - Activated sector [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

if !(_sector in KPLIB_sectors_factory || {_sector in KPLIB_sectors_city}) exitWith {};

private _supplied = PGVAR(suppliedSectors, []);

if (_sector in _supplied) exitWith {};

_supplied pushBack _sector;
KPLIB_resourcesLogic setVariable ["suppliedSectors", _supplied];

for "_crate" from 1 to ((ceil (random 3)) * KPLIB_param_resourcesMulti) do {
    private _position = [];

    for "_attempt" from 1 to SECTOR_CRATE_ATTEMPTS do {
        _position = ((markerPos _sector) getPos [random 50, random 360]) findEmptyPosition [10, 40, KPLIB_b_crateAmmo];

        if (_position isNotEqualTo []) exitWith {};
    };

    if (_position isEqualTo []) then {
        [format ["Couldn't find spawn position for resource crate for sector %1", _sector], "WARNING"] call KPLIB_fnc_core_log;
        continue;
    };

    [selectRandom KPLIB_crates, 100, _position] call KPLIB_fnc_resources_createCrate;
};
