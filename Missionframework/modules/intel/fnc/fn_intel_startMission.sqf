/*
    File: fn_intel_startMission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_intel_event_missionRequested handler on the server. Starts a secondary mission when
        none is running, the players can pay for it and the enemy still holds ground to place it
        on. The intel is only spent when the mission could be set up.

    Parameter(s):
        _index - Mission to start [NUMBER, defaults to -1]
        _player - Player who asked for it [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_index", MISSION_NONE, [0]],
    ["_player", objNull, [objNull]]
];

private _cost = [KPLIB_secondary_missions_costs, _index, -1] call KPLIB_fnc_core_selectOrDefault;

if (_cost < 0 || {PGVAR(mission, MISSION_NONE) != MISSION_NONE} || {_cost > ([] call KPLIB_fnc_intel_getIntel)}) exitWith {};

private _spawn = [MISSION_SPAWN_MIN_DISTANCE, MISSION_SPAWN_MAX_DISTANCE, false] call KPLIB_fnc_enemy_getSpawnPoint;

if (_spawn isEqualTo "") exitWith {
    ["KPLIB_intel_event_missionRefused", ["There is not enough enemy territory left for secondary missions."], _player] call CBA_fnc_targetEvent;
};

private _started = [_spawn] call ([
    KPLIB_fnc_intel_startFobHunt,
    KPLIB_fnc_intel_startConvoyHijack,
    KPLIB_fnc_intel_startRescue
] select _index);

if (!_started) exitWith {};

[-_cost] call KPLIB_fnc_intel_addIntel;

PSVAR(mission, _index);
