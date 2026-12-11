/*
    File: fn_logistics_tryAmbush.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Decides if guerillas ambush a loaded convoy on the road. This needs a low civilian reputation,
        no other ambush in progress and a road near the convoy. Raises
        KPLIB_logistics_event_convoyAmbushed with a copy of the convoy and the road when it happens.

    Parameter(s):
        _convoy - Convoy entry [ARRAY, defaults to []]

    Returns:
        Convoy was ambushed [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_convoy", [], [[]]]
];

_convoy params ["", "", "_positionA", "_positionB", "", "", "_loaded", "_status", "_time"];

if (
    _time > (([_convoy] call KPLIB_fnc_logistics_getTravelTime) - AMBUSH_SAFE_TICKS)
    || {_time < AMBUSH_SAFE_TICKS}
    || {_time % 2 != 0}
    || {_loaded isEqualTo CONVOY_NO_RESOURCES}
    || {GVAR(ambushActive)}
    || {KPLIB_civ_rep > AMBUSH_MAX_CIVREP}
) exitWith {false};

private _chance = KPLIB_convoy_ambush_chance;

if (_chance > 0) then {
    _chance = _chance + ([] call KPLIB_fnc_crGetMulti);
};

if (round random 100 > _chance) exitWith {false};

private _isGoingToB = _status == STATUS_TO_B;
private _destination = [_positionA, _positionB] select _isGoingToB;
private _origin = [_positionB, _positionA] select _isGoingToB;
private _position = _destination getPos [_time * CONVOY_DISTANCE_PER_TICK, _destination getDir _origin];
private _road = [_position, AMBUSH_ROAD_RADIUS, []] call BIS_fnc_nearestRoad;

if (isNull _road) exitWith {false};

SVAR(ambushActive, true);

["KPLIB_logistics_event_convoyAmbushed", [+_convoy, _road]] call CBA_fnc_localEvent;

true
