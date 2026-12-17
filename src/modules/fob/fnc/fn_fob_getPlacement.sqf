/*
    File: fn_fob_getPlacement.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-16
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the FOB placement reserved by a player.

    Parameter(s):
        _player - Player who started placement [OBJECT, defaults to objNull]
        _id - Placement ID [NUMBER, defaults to -1]

    Returns:
        Player, box or truck and placement ID, or an empty array if the reservation does not match [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_player", objNull, [objNull]],
    ["_id", -1, [0]]
];

if (!isServer) exitWith {[]};

private _placement = GVAR(placement);

if (_placement isEqualTo []) exitWith {[]};

_placement params ["_owner", "", "_currentId"];

if (_owner isNotEqualTo _player || {_id isNotEqualTo _currentId}) exitWith {[]};

_placement
