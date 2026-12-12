/*
    File: fn_enemy_spawnBattlegroupVehicle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns the next vehicle of a battlegroup and schedules the one after it.

    Parameter(s):
        _position - Position the battlegroup spawns at [ARRAY, defaults to [0, 0, 0]]
        _classes - Vehicle classes still to spawn [ARRAY, defaults to []]
        _groups - Groups spawned so far [ARRAY, defaults to []]
        _destination - Position the battlegroup attacks, [] for the nearest player FOB or sector [ARRAY, defaults to []]
        _withAirWing - Send an air wing along once the last vehicle is out [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_classes", [], [[]]],
    ["_groups", [], [[]]],
    ["_destination", [], [[]]],
    ["_withAirWing", false, [false]]
];

if (_destination isEqualTo []) then {
    _destination = [_position] call KPLIB_fnc_enemy_getNearestObjective;
};

if (_classes isEqualTo []) exitWith {
    if (_withAirWing) then {
        [_destination] call KPLIB_fnc_enemy_spawnAirWing;
    };

    {
        private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

        if (!isNull _headlessClient) then {
            _x setGroupOwner (owner _headlessClient);
        };
    } forEach (_groups select {local _x});
};

private _class = _classes deleteAt 0;

[_position, _class, false, true, {
    params ["_group", "_vehicle", "_arguments"];
    _arguments params ["_destination", "_class", "_groups"];

    if (isNull _group) exitWith {};

    [_group, _destination] call KPLIB_fnc_enemy_directBattlegroup;
    _groups pushBack _group;

    if (_class in KPLIB_o_troopTransports && {([] call KPLIB_fnc_core_getEnemyCount) < KPLIB_cap_battlegroup}) then {
        if (_vehicle isKindOf "Air") then {
            [_destination, _vehicle] call KPLIB_fnc_enemy_sendParatroopers;
        } else {
            [_vehicle] call KPLIB_fnc_enemy_transportTroops;
        };
    };
}, [_destination, _class, _groups]] call KPLIB_fnc_enemy_spawnVehicle;

[KPLIB_fnc_enemy_spawnBattlegroupVehicle, [_position, _classes, _groups, _destination, _withAirWing], BATTLEGROUP_SPAWN_INTERVAL] call CBA_fnc_waitAndExecute;
