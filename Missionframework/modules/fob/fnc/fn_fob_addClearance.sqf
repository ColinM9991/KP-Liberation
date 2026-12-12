/*
    File: fn_fob_addClearance.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Hides the trees, bushes and rocks around a position and remembers the clearance for the save.

    Parameter(s):
        _position  - Center of the clearance [POSITION, defaults to [0, 0, 0]]
        _radius    - Radius of the clearance [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_radius", 0, [0]]
];

private _clearances = GVAR(clearances);

if ((_clearances findIf {(_x select 0) isEqualTo _position}) isNotEqualTo -1) exitWith {};

[_position, _radius] call KPLIB_fnc_core_clearTerrain;
_clearances pushBack [_position, _radius];
