/*
    File: fn_logistics_carryCrate.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Attaches a crate in front of a player so that they carry it.

    Parameter(s):
        _crate - Crate to carry [OBJECT, defaults to objNull]
        _player - Player who carries it [OBJECT, defaults to player]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_crate", objNull, [objNull]],
    ["_player", player, [objNull]]
];

if (isNull _crate) exitWith {};

_crate attachTo [_player, CRATE_CARRY_OFFSET];
_player setVariable ["KPLIB_carriedObject", _crate];
