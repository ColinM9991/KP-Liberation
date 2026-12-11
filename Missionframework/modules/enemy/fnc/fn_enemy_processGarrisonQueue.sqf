/*
    File: fn_enemy_processGarrisonQueue.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Runs the next step of a garrison spawn and schedules the one after it. Stops when the queue
        is empty, which is also how a released sector cancels the rest of its garrison.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]
        _units - Units and vehicles of the garrison so far [ARRAY, defaults to []]
        _queue - Remaining steps as [name, arguments] [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]],
    ["_units", [], [[]]],
    ["_queue", [], [[]]]
];

if (_queue isEqualTo []) exitWith {};

(_queue deleteAt 0) params ["_step", "_arguments"];

private _position = markerPos _marker;

switch (_step) do {
    case "vehicle": {
        _arguments params ["_class"];

        private _vehicle = [_position, _class] call KPLIB_fnc_enemy_spawnVehicle;

        if (!isNull _vehicle) then {
            [group (effectiveCommander _vehicle), _position] call KPLIB_fnc_enemy_addDefenceWaypoints;

            _units pushBack _vehicle;
            _units append (crew _vehicle);
        };
    };
    case "buildings": {
        _arguments params ["_type", "_amount", "_positions"];

        _units append ([_type, _amount, _positions, _marker] call KPLIB_fnc_enemy_spawnBuildingSquad);
    };
    case "posts": {
        _units append ([_position] call KPLIB_fnc_enemy_spawnPostSquad);
    };
    case "squad": {
        _arguments params ["_type"];

        private _group = [_marker, [_type] call KPLIB_fnc_enemy_getSquadComposition] call KPLIB_fnc_enemy_spawnSquad;

        [_group, _position] call KPLIB_fnc_enemy_addDefenceWaypoints;

        _units append (units _group);
    };
    case "civilians": {
        _arguments params ["_buildingRange", "_iedCount", "_guerilla"];

        if (KPLIB_use_liberation_civilians && {KPLIB_param_civActivity > 0}) then {
            _units append ([_marker] call KPLIB_fnc_spawnCivilians);
        };

        [_marker, _buildingRange, _iedCount] spawn ied_manager;

        if (_guerilla) then {
            [_marker] spawn sector_guerilla;
        };
    };
    case "done": {
        [{
            ["KPLIB_campaign_event_garrisonSpawned", _this] call CBA_fnc_serverEvent;
        }, [_marker], GARRISON_SETTLE_DELAY] call CBA_fnc_waitAndExecute;
    };
};

[KPLIB_fnc_enemy_processGarrisonQueue, _this, GARRISON_STEP_DELAY] call CBA_fnc_waitAndExecute;
