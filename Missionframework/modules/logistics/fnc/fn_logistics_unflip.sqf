/*
    File: fn_logistics_unflip.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lifts a vehicle slightly and aligns it with the ground below it. Has to run where the vehicle
        is local.

    Parameter(s):
        _vehicle - Vehicle to set upright [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_vehicle", objNull, [objNull]]
];

if (isNull _vehicle) exitWith {};

private _position = getPosATL _vehicle;

_vehicle setPos [_position select 0, _position select 1, UNFLIP_HEIGHT];
_vehicle setVectorUp surfaceNormal _position;
