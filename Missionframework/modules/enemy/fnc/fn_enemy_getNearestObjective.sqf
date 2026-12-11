/*
    File: fn_enemy_getNearestObjective.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Finds the player FOB or player sector nearest to a position.

    Parameter(s):
        _position - Position to search from [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Position of the objective, empty when the players hold nothing [ARRAY]
*/

params [
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

private _objectives = ([] call KPLIB_fnc_fob_getFobs) + (([] call KPLIB_fnc_campaign_getPlayerSectors) apply {markerPos _x});

if (_objectives isEqualTo []) exitWith {[]};

_objectives = _objectives apply {[_x distance2D _position, _x]};
_objectives sort true;

(_objectives select 0) select 1
