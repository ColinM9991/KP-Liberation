/*
    File: fn_civilian_markTip.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks what a civilian pointed out on the map for a while.

    Parameter(s):
        _position - Position the civilian pointed at [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

private _count = GVAR(tipCount) + 1;
private _marker = createMarker [format ["%1%2", TIP_MARKER_PREFIX, _count], _position];

_marker setMarkerTypeLocal "hd_unknown";
_marker setMarkerColorLocal KPLIB_color_enemyActive;
_marker setMarkerText (localize "STR_CIV_TIP_MARKER");

SVAR(tipCount, _count);

[{
    deleteMarker _this;
}, _marker, TIP_MARKER_TIME] call CBA_fnc_waitAndExecute;
