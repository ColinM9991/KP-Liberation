/*
    File: fn_resources_spawnSectorCrates.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_campaign_event_sectorActivated handler on the server. Leaves resource crates at a city or factory.

    Parameter(s):
        _sector - Activated sector [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

if !(([_sector] call KPLIB_fnc_campaign_getSectorType) in ["factory", "city"]) exitWith {};

private _supplied = PGVAR(suppliedSectors, []);

if (_sector in _supplied) exitWith {};

_supplied pushBack _sector;
KPLIB_resourcesLogic setVariable ["suppliedSectors", _supplied];

private _steps = [];

for "_crate" from 1 to ((ceil (random 3)) * KPLIB_param_resourcesMulti) do {
    _steps pushBack [KPLIB_fnc_resources_spawnSectorCrate, [_sector]];
};

[_steps] call KPLIB_fnc_core_runSteps;
