/*
    File: fn_civilian_startSectorGuerilla.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends the guerilla group of a sector into the fight once all its fighters are spawned, and sometimes
        a vehicle after it.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]
        _group - Guerilla group [GROUP, defaults to grpNull]
        _start - Position the group started from [ARRAY, defaults to [0, 0, 0]]
        _groups - Guerilla groups of the sector, the vehicle group is added [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_sector", "", [""]],
    ["_group", grpNull, [grpNull]],
    ["_start", [0, 0, 0], [[]], [2, 3]],
    ["_groups", [], [[]]]
];

if (isNull _group) exitWith {};

private _center = markerPos _sector;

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
