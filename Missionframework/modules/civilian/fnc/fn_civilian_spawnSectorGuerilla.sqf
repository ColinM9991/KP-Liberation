/*
    File: fn_civilian_spawnSectorGuerilla.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends a guerilla group, sometimes followed by a vehicle, from outside into the fight for an
        activated sector. Whose side they are on depends on the civilian reputation.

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

private _group = [_start] call KPLIB_fnc_civilian_spawnGuerillaGroup;
private _groups = [_group];

GVAR(sectorGuerilla) set [_sector, _groups];

[_group] call KPLIB_fnc_core_resetWaypoints;
[_group, _center, 100, ["MOVE"], ["FULL", "AWARE", "YELLOW", 30]] call KPLIB_fnc_core_addWaypoints;
[_group, _center, 200, ["SAD", "SAD", "SAD", "CYCLE"], ["NORMAL"]] call KPLIB_fnc_core_addWaypoints;

if ((random 100) <= GUERILLA_VEHICLE_CHANCE && {KPLIB_r_vehicles isNotEqualTo []}) then {
    [{
        params ["_sector", "_start", "_groups"];

        if !(_sector in GVAR(sectorGuerilla)) exitWith {};

        _groups pushBack ([_sector, _start] call KPLIB_fnc_civilian_spawnGuerillaVehicle);
    }, [_sector, _start, _groups], GUERILLA_VEHICLE_DELAY] call CBA_fnc_waitAndExecute;
};
