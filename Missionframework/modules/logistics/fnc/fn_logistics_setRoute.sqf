/*
    File: fn_logistics_setRoute.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives a convoy on standby a route and the cargo to carry in each direction, and starts it at
        position A. A resource can only be carried in one direction and two convoys cannot serve the
        same pair of places.

    Parameter(s):
        _index - Index of the convoy [NUMBER, defaults to -1]
        _positionA - First end of the route [ARRAY, defaults to [0, 0, 0]]
        _cargoA - [supplies, ammo, fuel] to take from A to B [ARRAY, defaults to [0, 0, 0]]
        _positionB - Second end of the route [ARRAY, defaults to [0, 0, 0]]
        _cargoB - [supplies, ammo, fuel] to take from B to A [ARRAY, defaults to [0, 0, 0]]
        _player - Player who asked for it [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_index", -1, [0]],
    ["_positionA", [0, 0, 0], [[]], [2, 3]],
    ["_cargoA", [0, 0, 0], [[]], 3],
    ["_positionB", [0, 0, 0], [[]], [2, 3]],
    ["_cargoB", [0, 0, 0], [[]], 3],
    ["_player", objNull, [objNull]]
];

private _convoys = +PGVAR(convoys, []);
private _convoy = [_convoys, _index, []] call KPLIB_fnc_core_selectOrDefault;

if (
    _convoy isEqualTo []
    || {(_convoy select CONVOY_STATUS) != STATUS_STANDBY}
    || {(_convoy select CONVOY_TRUCKS) <= 0}
) exitWith {};

_cargoA = _cargoA apply {0 max floor _x};
_cargoB = _cargoB apply {0 max floor _x};

private _ends = [_positionA, _positionB];

if (
    (_cargoA isEqualTo CONVOY_NO_RESOURCES && {_cargoB isEqualTo CONVOY_NO_RESOURCES})
    || {([0, 1, 2] findIf {(_cargoA select _x) != 0 && {(_cargoB select _x) != 0}}) != -1}
    || {_positionA isEqualTo _positionB}
    || {(_convoys findIf {(_x select CONVOY_POSITION_A) in _ends && {(_x select CONVOY_POSITION_B) in _ends}}) != -1}
) exitWith {
    [localize "STR_LOGISTIC_SAVE_ERROR"] remoteExec ["hint", _player];
};

_convoy set [CONVOY_POSITION_A, _positionA];
_convoy set [CONVOY_POSITION_B, _positionB];
_convoy set [CONVOY_CARGO_A, _cargoA];
_convoy set [CONVOY_CARGO_B, _cargoB];
_convoy set [CONVOY_STATUS, STATUS_AT_A];
_convoy set [CONVOY_TIME, (([_cargoA] call KPLIB_fnc_logistics_getLoadingTime) min (_convoy select CONVOY_TRUCKS)) + 1];
_convoy set [CONVOY_FLAG, FLAG_UNLOAD];

[_convoys] call KPLIB_fnc_logistics_setConvoys;
