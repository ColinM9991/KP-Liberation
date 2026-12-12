/*
    File: fn_fob_getNearest.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Finds the FOB nearest to a position.

    Parameter(s):
        _position - Position to search from [ARRAY, defaults to getPos player]

    Returns:
        FOB position, empty without a FOB [ARRAY]
*/

params [
    ["_position", getPosATL player, [[]], [2, 3]]
];

private _fobs = [] call KPLIB_fnc_fob_getFobs;

if (_fobs isEqualTo []) exitWith {[]};

private _distances = _fobs apply {_position distance2D _x};

_fobs select (_distances find (selectMin _distances))
