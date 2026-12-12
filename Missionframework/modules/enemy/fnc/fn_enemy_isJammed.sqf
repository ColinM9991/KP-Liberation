/*
    File: fn_enemy_isJammed.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether an enemy jammer covers a position.

    Parameter(s):
        _position - Position to check [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Radio traffic about the position can not be intercepted [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

(([] call KPLIB_fnc_enemy_getInstallations) findIf {
    _x params ["_kind", "", "_site"];

    (_site distance2D _position) < ((GVAR(installationKinds) getOrDefault [_kind, createHashMap]) getOrDefault ["jamRange", 0])
}) > -1
