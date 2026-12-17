/*
    File: fn_civilian_getIedPosition.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-17
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Picks a spot for an IED charge on a road piece or just beside it.

    Parameter(s):
        _road - Road piece [OBJECT, defaults to objNull]
        _roadside - Place beside the road instead of on it [BOOL, defaults to false]

    Returns:
        Position, or an empty array when the spot is unusable [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_road", objNull, [objNull]],
    ["_roadside", false, [false]]
];

if (isNull _road) exitWith {[]};

(getRoadInfo _road) params ["", "_width", "", "", "", "", "_start", "_end"];

private _direction = if (_start isEqualTo _end) then [{getDir _road}, {_start getDir _end}];
private _side = _direction + selectRandom [90, -90];
private _distance = if (_roadside) then [{
    ((_width max IED_ROAD_MIN_WIDTH) / 2) + IED_ROADSIDE_MIN + random (IED_ROADSIDE_MAX - IED_ROADSIDE_MIN)
}, {
    random IED_ROAD_LATERAL
}];
private _position = (getPosATL _road) getPos [_distance, _side];

if (surfaceIsWater _position || {_roadside && {isOnRoad _position}}) exitWith {[]};

_position
