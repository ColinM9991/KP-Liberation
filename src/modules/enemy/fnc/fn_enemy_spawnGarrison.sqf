/*
    File: fn_enemy_spawnGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns the garrison of an activated sector on this machine.

    Parameter(s):
        _marker        - Sector marker [STRING, defaults to ""]
        _fortification - Fortification level of the sector [NUMBER, defaults to 0]
        _record - Remaining strength of the garrison [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]],
    ["_fortification", 0, [0]],
    ["_record", [], [[]]]
];

private _position = markerPos _marker;
private _units = [];
private _queue = [];

GVAR(garrisons) set [_marker, _units];
GVAR(garrisonQueues) set [_marker, _queue];

([_marker, _fortification, _record] call KPLIB_fnc_enemy_getGarrisonComposition) params [
    "_squadType", "_squadCount", "_vehicles", "_buildingUnits", "_buildingRange"
];

if (KPLIB_sectorspawn_debug) then {
    ["KPLIB_core_event_logRequested", [
        format [
            "Sector %1 (%2) garrison on %3 - Squad type: %4 - Squads: %5 - Vehicles: %6 - Building units: %7",
            markerText _marker, _marker, [] call KPLIB_fnc_core_getMachineName, _squadType, _squadCount, count _vehicles, _buildingUnits
        ],
        "SECTORSPAWN"
    ]] call CBA_fnc_serverEvent;
};

{
    _queue pushBack [KPLIB_fnc_enemy_spawnGarrisonVehicle, [_marker, _x, _units]];
} forEach _vehicles;

if (_buildingUnits > 0) then {
    private _buildingPositions = [];

    {
        _buildingPositions append (_x buildingPos -1);
    } forEach ((_position nearObjects ["House", _buildingRange]) select {alive _x});

    if (count _buildingPositions > GARRISON_MIN_BUILDING_POSITIONS) then {
        private _amount = _buildingUnits min (floor ((count _buildingPositions) * KPLIB_defended_buildingpos_part));
        private _holder = [];
        private _classes = [];

        for "_spawned" from 0 to (_amount - 1) do {
            if (_spawned % GARRISON_GROUP_SIZE == 0) then {
                _holder = [grpNull, _position];
                _classes = [[] call KPLIB_fnc_enemy_getSquadComposition, KPLIB_o_militiaInfantry] select (_squadType == "militia");
            };

            _queue pushBack [KPLIB_fnc_enemy_spawnBuildingUnit, [_holder, _classes, _buildingPositions, _marker, _units]];
        };
    };
};

private _postHolder = [grpNull, _position];

{
    _queue pushBack [KPLIB_fnc_enemy_spawnPostUnit, [_postHolder, _x, _units]];
} forEach ((nearestObjects [_position, POST_CLASSES, KPLIB_range_sectorCapture, true]) select {alive _x});

private _strength = [] call KPLIB_fnc_enemy_getStrengthFactor;

for "_squad" from 1 to _squadCount do {
    private _holder = [grpNull, []];
    private _classes = [_squadType] call KPLIB_fnc_enemy_getSquadComposition;

    _queue pushBack [KPLIB_fnc_enemy_findSquadPosition, [_holder, _marker]];

    {
        _queue pushBack [KPLIB_fnc_enemy_spawnGroupUnit, [_holder, _x, _units]];
    } forEach (_classes select [0, round ((count _classes) * _strength)]);

    _queue pushBack [KPLIB_fnc_enemy_startGarrisonSquad, [_holder, _position]];
};

private _plannedInfantry = {(_x select 0) in GARRISON_INFANTRY_STEPS} count _queue;
private _plan = [_plannedInfantry, count _vehicles];

GVAR(garrisonPlans) set [_marker, _plan];

_queue pushBack [{
    [{
        ["KPLIB_campaign_event_garrisonSpawned", _this] call CBA_fnc_serverEvent;
    }, _this, GARRISON_SETTLE_DELAY] call CBA_fnc_waitAndExecute;
}, [_marker]];

[_queue] call KPLIB_fnc_core_runSteps;
