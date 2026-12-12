/*
    File: fn_enemy_getTargetPosition.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the position of an operation target.

    Parameter(s):
        _target - Target of an operation [STRING, OBJECT or ARRAY]

    Returns:
        Position of the target [POSITION]
*/

params ["_target"];

if (isNil "_target") exitWith {[0, 0, 0]};

if (_target isEqualType "") exitWith {markerPos _target};

if (_target isEqualType objNull) exitWith {getPosATL _target};

_target param [0, [0, 0, 0]]
