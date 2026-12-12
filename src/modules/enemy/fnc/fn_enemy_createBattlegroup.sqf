/*
    File: fn_enemy_createBattlegroup.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends a battlegroup from the nearest enemy sector towards a target as a virtual group.

    Parameter(s):
        _target - Marker or position to attack [STRING or ARRAY, defaults to ""]
        _infantryOnly - Send infantry squads instead of vehicles [BOOL, defaults to false]

    Returns:
        The battlegroup set off [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_target", "", ["", []]],
    ["_infantryOnly", false, [false]]
];

if (KPLIB_endgame isEqualTo 1) exitWith {false};

private _destination = if (_target isEqualType "") then [{markerPos _target}, {_target}];
private _origins = (([] call KPLIB_fnc_campaign_getEnemySectors) apply {
    [(markerPos _x) distance2D _destination, _x]
}) select {(_x select 0) >= BATTLEGROUP_ORIGIN_MIN_DISTANCE};

if (_origins isEqualTo []) exitWith {false};

_origins sort true;

private _origin = (_origins select 0) select 1;
private _readiness = PGVAR(readiness, 0);
private _size = (round (KPLIB_battlegroup_size * ([] call KPLIB_fnc_enemy_getStrengthFactor) * (sqrt KPLIB_param_aggressivity))) min BATTLEGROUP_MAX_SIZE;

if (_readiness < 60) then {
    _size = round (_size * 0.65);
};

private _data = createHashMapFromArray [
    ["destination", [_destination select 0, _destination select 1, 0]],
    ["origin", _origin]
];
private _speed = BATTLEGROUP_SPEED_VEHICLE;

if (_infantryOnly) then {
    private _classes = [KPLIB_o_inf_classes, KPLIB_o_militiaInfantry] select (_readiness < 50);
    private _squads = [];

    if (_classes isNotEqualTo []) then {
        for "_squad" from 1 to (round ((12 max (_size * 4)) / BATTLEGROUP_SQUAD_SIZE)) do {
            private _members = [];

            for "_member" from 1 to BATTLEGROUP_SQUAD_SIZE do {
                _members pushBack (selectRandom _classes);
            };

            _squads pushBack _members;
        };
    };

    _data set ["squads", _squads];
    _speed = BATTLEGROUP_SPEED_INFANTRY;
} else {
    private _pool = [KPLIB_o_battleGrpVehicles, KPLIB_o_battleGrpVehiclesLight] select (_readiness < 50);
    private _vehicles = [];

    if (_pool isNotEqualTo []) then {
        for "_vehicle" from 1 to _size do {
            _vehicles pushBack (selectRandom _pool);
        };
    };

    _data set ["vehicles", _vehicles];
    _data set ["airWing", KPLIB_param_aggressivity > ATTACK_MIN_AGGRESSIVITY];
};

if ((_data getOrDefault ["squads", []]) isEqualTo [] && {(_data getOrDefault ["vehicles", []]) isEqualTo []}) exitWith {false};

private _profile = [BATTLEGROUP_PROFILE_TYPE, KPLIB_side_enemy, markerPos _origin, [_destination], _speed, _data] call KPLIB_fnc_profile_create;

if (isNull _profile) exitWith {false};

if (!_infantryOnly) then {
    [-(round (_size + random _size))] call KPLIB_fnc_enemy_addReadiness;
};

["stats_hostile_battlegroups"] call KPLIB_fnc_campaign_addStat;
["KPLIB_enemy_event_battlegroupSpawned", [_origin]] call CBA_fnc_globalEvent;

true
