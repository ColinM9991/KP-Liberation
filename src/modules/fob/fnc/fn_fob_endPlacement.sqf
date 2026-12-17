/*
    File: fn_fob_endPlacement.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-16
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Releases a matching FOB placement reservation.

    Parameter(s):
        _player - Player who started placement [OBJECT, defaults to objNull]
        _id - Placement ID [NUMBER, defaults to -1]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_player", objNull, [objNull]],
    ["_id", -1, [0]]
];

if (([_player, _id] call KPLIB_fnc_fob_getPlacement) isEqualTo []) exitWith {};

SVAR(placement, []);
PSVAR(placementActive, false);
