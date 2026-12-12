/*
    File: fn_logistics_getConvoyPosition.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the place a travelling convoy has reached on its route.

    Parameter(s):
        _convoy - Convoy [ARRAY, defaults to []]

    Returns:
        Position [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_convoy", [], [[]]]
];

_convoy params ["", "", "_positionA", "_positionB", "", "", "", "_status", "_time"];

private _isGoingToB = _status == STATUS_TO_B;
private _destination = [_positionA, _positionB] select _isGoingToB;
private _origin = [_positionB, _positionA] select _isGoingToB;

_destination getPos [_time * CONVOY_DISTANCE_PER_TICK, _destination getDir _origin]
