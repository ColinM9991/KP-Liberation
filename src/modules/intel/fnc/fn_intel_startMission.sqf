/*
    File: fn_intel_startMission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_intel_event_missionRequested handler on the server. Starts a registered secondary mission next to the ones already running.

    Parameter(s):
        _name - Name of the mission to start [STRING, defaults to ""]
        _player - Player who asked for it [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_name", MISSION_NONE, [""]],
    ["_player", objNull, [objNull]]
];

if (
    isNull _player
    || {!([_player] call KPLIB_fnc_command_hasDirectAccess) && {!([_player, "misc"] call KPLIB_fnc_command_playerHasPermission)}}
) exitWith {};

private _running = PGVAR(running, []);

if (!(_name in GVAR(tasks)) || {_name in _running} || {count _running >= MISSION_MAX_RUNNING}) exitWith {};

private _definition = GVAR(tasks) get _name;
private _cost = [_name] call KPLIB_fnc_intel_getTaskCost;

if (_cost > ([] call KPLIB_fnc_intel_getIntel)) exitWith {};

private _spawn = "";

if (_definition getOrDefault ["needsSpawn", true]) then {
    _spawn = [MISSION_SPAWN_MIN_DISTANCE, MISSION_SPAWN_MAX_DISTANCE, false] call KPLIB_fnc_enemy_getSpawnPoint;
};

if ((_definition getOrDefault ["needsSpawn", true]) && {_spawn isEqualTo ""}) exitWith {
    ["KPLIB_intel_event_missionRefused", ["STR_SECONDARY_NOT_ENOUGH_TERRITORY"], _player] call CBA_fnc_targetEvent;
};

if !([_spawn] call (_definition get "start")) exitWith {
    ["KPLIB_intel_event_missionRefused", ["STR_SECONDARY_NOT_ENOUGH_TERRITORY"], _player] call CBA_fnc_targetEvent;
};

[-_cost] call KPLIB_fnc_intel_addIntel;

private _offers = PGVAR(offers, createHashMap);

_offers deleteAt _name;
PSVAR(offers, _offers);

_running pushBack _name;
PSVAR(running, _running);
