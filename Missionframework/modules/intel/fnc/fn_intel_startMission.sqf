/*
    File: fn_intel_startMission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_intel_event_missionRequested handler on the server. Starts a registered secondary mission when the players can pay for it.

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

if (!(_name in GVAR(tasks)) || {PGVAR(mission, MISSION_NONE) isNotEqualTo MISSION_NONE}) exitWith {};

private _definition = GVAR(tasks) get _name;
private _cost = [] call (_definition get "getCost");

if (_cost > ([] call KPLIB_fnc_intel_getIntel)) exitWith {};

private _spawn = [MISSION_SPAWN_MIN_DISTANCE, MISSION_SPAWN_MAX_DISTANCE, false] call KPLIB_fnc_enemy_getSpawnPoint;

if (_spawn isEqualTo "") exitWith {
    ["KPLIB_intel_event_missionRefused", ["STR_SECONDARY_NOT_ENOUGH_TERRITORY"], _player] call CBA_fnc_targetEvent;
};

if !([_spawn] call (_definition get "start")) exitWith {};

[-_cost] call KPLIB_fnc_intel_addIntel;
PSVAR(mission, _name);
