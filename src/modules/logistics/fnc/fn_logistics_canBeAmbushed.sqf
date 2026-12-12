/*
    File: fn_logistics_canBeAmbushed.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether a travelling convoy is at a point of its route where it may be ambushed.

    Parameter(s):
        _convoy - Convoy [ARRAY, defaults to []]

    Returns:
        Convoy may be ambushed [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_convoy", [], [[]]]
];

_convoy params ["", "", "", "", "", "", "_loaded", "", "_time"];

_time >= AMBUSH_SAFE_TICKS
&& {_time <= ([_convoy] call KPLIB_fnc_logistics_getTravelTime) - AMBUSH_SAFE_TICKS}
&& {_time % 2 == 0}
&& {_loaded isNotEqualTo CONVOY_NO_RESOURCES}
&& {!GVAR(ambushActive)}
