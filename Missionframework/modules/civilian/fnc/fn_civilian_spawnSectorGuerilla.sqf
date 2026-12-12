/*
    File: fn_civilian_spawnSectorGuerilla.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends a guerilla group, sometimes followed by a vehicle, from outside into the fight for an
        activated sector. Whose side they are on depends on the civilian reputation. The first fighter
        is created here, the others are added as steps to the population steps of the sector.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

private _center = markerPos _sector;
private _start = [];

for "_attempt" from 1 to GUERILLA_POSITION_ATTEMPTS do {
    private _candidate = _center getPos [GUERILLA_START_DISTANCE + round (random GUERILLA_START_SPREAD), random 360];

    if (!surfaceIsWater _candidate && {([_candidate, GUERILLA_START_CLEARANCE, KPLIB_side_player] call KPLIB_fnc_core_getUnitsCount) == 0}) exitWith {
        _start = _candidate;
    };
};

if (_start isEqualTo []) exitWith {};

private _direction = GUERILLA_DIRECTIONS select ((round ((_center getDir _start) / 45)) % 8);

["KPLIB_core_event_notificationRequested", ["lib_asymm_guerilla_incoming", [markerText _sector, _direction]]] call CBA_fnc_globalEvent;

private _tier = [] call KPLIB_fnc_civilian_getResistanceTier;
private _group = createGroup [KPLIB_side_resistance, true];
private _groups = [_group];
private _steps = GVAR(populationSteps) getOrDefault [_sector, []];

GVAR(sectorGuerilla) set [_sector, _groups];

[_group, _start, _tier] call KPLIB_fnc_civilian_spawnGuerillaUnit;

for "_member" from 2 to ([] call KPLIB_fnc_civilian_getGuerillaGroupSize) do {
    _steps pushBack [KPLIB_fnc_civilian_spawnGuerillaUnit, [_group, _start, _tier]];
};

_steps pushBack [KPLIB_fnc_civilian_startSectorGuerilla, [_sector, _group, _start, _groups]];
