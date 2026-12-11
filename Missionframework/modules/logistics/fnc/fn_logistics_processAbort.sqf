/*
    File: fn_logistics_processAbort.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Advances a convoy that was called off. It unloads what it carries where it stopped and goes
        back on standby when its time is up.

    Parameter(s):
        _convoy - Convoy entry, changed in place [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_convoy", [], [[]]]
];

_convoy params ["", "", "_positionA", "_positionB", "", "", "", "_status", "_time"];

if (_time > 1) exitWith {
    _convoy set [CONVOY_FLAG, FLAG_UNLOAD];

    [_convoy, [_positionB, _positionA] select (_status == STATUS_ABORT_A)] call KPLIB_fnc_logistics_unloadConvoy;
};

[_convoy] call KPLIB_fnc_logistics_resetConvoy;
