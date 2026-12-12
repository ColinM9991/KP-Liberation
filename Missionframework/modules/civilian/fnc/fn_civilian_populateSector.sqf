/*
    File: fn_civilian_populateSector.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_civilian_event_populationRequested handler. Spawns the civilians of an activated
        sector and, when the civilians have taken a side, IEDs against the players or guerillas
        that join the fight. Everything is spawned in steps, one group or IED at a time.

    Parameter(s):
        _sector - Activated sector [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

private _units = [];
private _steps = [];

GVAR(sectorUnits) set [_sector, _units];
GVAR(populationSteps) set [_sector, _steps];

if (KPLIB_use_liberation_civilians && {KPLIB_param_civActivity > 0}) then {
    for "_civilian" from 1 to ([_sector] call KPLIB_fnc_civilian_getSectorCivilianCount) do {
        _steps pushBack [KPLIB_fnc_civilian_spawnSectorCivilian, [_sector, _units]];
    };
};

if (_sector in (KPLIB_sectors_capital + KPLIB_sectors_city + KPLIB_sectors_factory)) then {
    ([_sector] call KPLIB_fnc_civilian_getSectorIedPlan) params ["_iedCount", "_iedRadius"];

    for "_ied" from 1 to _iedCount do {
        _steps pushBack [KPLIB_fnc_civilian_spawnIeds, [_sector, _iedRadius, 1, false]];
    };

    if ((random 100) <= KPLIB_resistance_sector_chance && {([] call KPLIB_fnc_civilian_getReputationTier) > 0}) then {
        _steps pushBack [KPLIB_fnc_civilian_spawnSectorGuerilla, [_sector]];
    };
};

[_steps, POPULATION_STEP_INTERVAL, POPULATION_START_DELAY] call KPLIB_fnc_core_runSteps;
