/*
    File: fn_civilian_populateSector.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_civilian_event_populationRequested handler. Spawns the civilians of an activated
        sector and, when the civilians have taken a side, IEDs against the players or guerillas
        that join the fight.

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

GVAR(sectorUnits) set [_sector, _units];

if (KPLIB_use_liberation_civilians && {KPLIB_param_civActivity > 0}) then {
    _units append ([_sector] call KPLIB_fnc_civilian_spawnSectorCivilians);
};

if !(_sector in (KPLIB_sectors_capital + KPLIB_sectors_city + KPLIB_sectors_factory)) exitWith {};

[_sector] call KPLIB_fnc_civilian_spawnSectorIeds;

if ((random 100) <= KPLIB_resistance_sector_chance && {([] call KPLIB_fnc_civilian_getReputationTier) > 0}) then {
    [_sector] call KPLIB_fnc_civilian_spawnSectorGuerilla;
};
