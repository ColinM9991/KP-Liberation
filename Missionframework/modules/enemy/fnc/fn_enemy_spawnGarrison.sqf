/*
    File: fn_enemy_spawnGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts spawning the garrison of an activated sector on this machine. The garrison is split
        into steps that run one after the other, so a large sector does not freeze a frame.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]]
];

private _position = markerPos _marker;
private _units = [];
private _queue = [];

GVAR(garrisons) set [_marker, _units];
GVAR(garrisonQueues) set [_marker, _queue];

([_marker] call KPLIB_fnc_enemy_getGarrisonComposition) params [
    "_squadType", "_squadCount", "_vehicles", "_buildingUnits", "_buildingRange", "_iedCount", "_guerilla"
];

if (KPLIB_sectorspawn_debug) then {
    [
        format [
            "Sector %1 (%2) garrison on %3 - Squad type: %4 - Squads: %5 - Vehicles: %6 - Building units: %7",
            markerText _marker, _marker, debug_source, _squadType, _squadCount, count _vehicles, _buildingUnits
        ],
        "SECTORSPAWN"
    ] remoteExecCall ["KPLIB_fnc_core_log", 2];
};

{
    _queue pushBack ["vehicle", [_x]];
} forEach _vehicles;

if (_buildingUnits > 0) then {
    private _buildingPositions = [];

    {
        _buildingPositions append (_x buildingPos -1);
    } forEach ((nearestObjects [_position, ["House"], _buildingRange]) select {alive _x});

    if (count _buildingPositions > GARRISON_MIN_BUILDING_POSITIONS) then {
        private _amount = _buildingUnits min (floor ((count _buildingPositions) * KPLIB_defended_buildingpos_part));

        for "_spawned" from 0 to (_amount - 1) step GARRISON_GROUP_SIZE do {
            _queue pushBack ["buildings", [_squadType, (_amount - _spawned) min GARRISON_GROUP_SIZE, _buildingPositions]];
        };
    };
};

_queue pushBack ["posts", []];

for "_squad" from 1 to _squadCount do {
    _queue pushBack ["squad", [_squadType]];
};

_queue pushBack ["civilians", [_buildingRange, _iedCount, _guerilla]];
_queue pushBack ["done", []];

[_marker, _units, _queue] call KPLIB_fnc_enemy_processGarrisonQueue;
