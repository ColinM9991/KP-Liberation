/*
    File: fn_logistics_processStop.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Advances a convoy that stands at one end of its route. It first unloads what it carries, then
        loads what it should take along, and leaves when its time is up. A convoy with nothing left to
        do goes back on standby.

    Parameter(s):
        _convoy - Convoy entry, changed in place [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_convoy", [], [[]]]
];

_convoy params ["", "", "_positionA", "_positionB", "_cargoA", "_cargoB", "_loaded", "_status", "_time", "_flag"];

private _isAtA = _status == STATUS_AT_A;

if (_time > 1) exitWith {
    private _position = [_positionB, _positionA] select _isAtA;
    private _cargoIndex = [CONVOY_CARGO_B, CONVOY_CARGO_A] select _isAtA;

    if (_flag == FLAG_NO_SPACE) then {_flag = FLAG_UNLOAD;};
    if (_flag == FLAG_NO_RESOURCES) then {_flag = FLAG_LOAD;};

    _convoy set [CONVOY_FLAG, _flag];

    if (_flag == FLAG_UNLOAD && {_loaded isNotEqualTo CONVOY_NO_RESOURCES}) then {
        [_convoy, _position] call KPLIB_fnc_logistics_unloadConvoy;
    } else {
        _convoy set [CONVOY_FLAG, FLAG_LOAD];
    };

    if ((_convoy select CONVOY_FLAG) == FLAG_LOAD && {(_convoy select _cargoIndex) isNotEqualTo CONVOY_NO_RESOURCES}) then {
        [_convoy, _position, _cargoIndex] call KPLIB_fnc_logistics_loadConvoy;
    };
};

if (
    _cargoA isEqualTo CONVOY_NO_RESOURCES
    && {_cargoB isEqualTo CONVOY_NO_RESOURCES}
    && {_loaded isEqualTo CONVOY_NO_RESOURCES}
) exitWith {
    [_convoy] call KPLIB_fnc_logistics_resetConvoy;
};

_convoy set [CONVOY_STATUS, [STATUS_TO_A, STATUS_TO_B] select _isAtA];
_convoy set [CONVOY_TIME, [_convoy] call KPLIB_fnc_logistics_getTravelTime];
_convoy set [CONVOY_FLAG, FLAG_UNLOAD];
