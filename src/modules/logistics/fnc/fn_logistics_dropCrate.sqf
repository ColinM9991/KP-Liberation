/*
    File: fn_logistics_dropCrate.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Puts down the crate a player carries, unless a unit or vehicle is in the way.

    Parameter(s):
        _player - Player who carries a crate [OBJECT, defaults to player]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_player", player, [objNull]]
];

private _crate = _player getVariable ["KPLIB_carriedObject", objNull];
private _clearance = (sizeOf typeOf _crate) * CRATE_DROP_CLEARANCE_FACTOR;
private _blocking = (_crate nearEntities [["Man", "Air", "Car", "Tank"], _clearance]) - [_crate, _player];

if (_blocking isNotEqualTo []) exitWith {
    hint format [localize "STR_PLACEMENT_IMPOSSIBLE", count _blocking, _clearance toFixed 0];
};

_player setVariable ["KPLIB_carriedObject", nil];
detach _crate;
_crate awake true;
