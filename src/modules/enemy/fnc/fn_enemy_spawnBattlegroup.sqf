/*
    File: fn_enemy_spawnBattlegroup.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawn code of the battlegroup profiles. Spawns the squads and vehicles of a battlegroup and sends them at its target.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        Groups of the battlegroup, filled as they spawn [ARRAY of GROUPs]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _position = [_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get;
private _destination = _data getOrDefault ["destination", _position];
private _roads = _position nearRoads BATTLEGROUP_ROAD_RANGE;

if (_roads isNotEqualTo []) then {
    _position = getPosATL (_roads select 0);
};

if (worldName in KPLIB_battlegroup_clearance) then {
    [_position, 15] call KPLIB_fnc_core_clearTerrain;
};

private _groups = [];

{
    private _group = createGroup [KPLIB_side_enemy, true];

    _groups pushBack _group;

    [_group, _x apply {[_x, _position, "PRIVATE", BATTLEGROUP_SQUAD_PLACEMENT]}, {}, {
        params ["_group", "_destination"];

        [_group, _destination] call KPLIB_fnc_enemy_startBattlegroupSquad;
    }, _destination] call KPLIB_fnc_core_spawnUnits;
} forEach (_data getOrDefault ["squads", []]);

private _vehicles = _data getOrDefault ["vehicles", []];

if !([] call KPLIB_fnc_core_isFlyingWeather) then {
    _vehicles = _vehicles select {!(_x in KPLIB_o_helicopters)};
};

if (_vehicles isNotEqualTo []) then {
    [_position, +_vehicles, _groups, _destination, _data getOrDefault ["airWing", false]] call KPLIB_fnc_enemy_spawnBattlegroupVehicle;
    _data set ["airWing", false];
};

_groups
