/*
    File: fn_logistics_canUnflip.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks if the given object is an empty, unlocked land vehicle away from the start base that a
        player may set back on its wheels.

    Parameter(s):
        _vehicle - Object to check [OBJECT, defaults to objNull]

    Returns:
        Vehicle can be unflipped [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_vehicle", objNull, [objNull]]
];

(_vehicle isKindOf "Car" || {_vehicle isKindOf "Tank"})
&& {crew _vehicle isEqualTo []}
&& {(locked _vehicle) in [0, 1]}
&& {(_vehicle distance startbase) > STARTBASE_SAFE_RADIUS}
