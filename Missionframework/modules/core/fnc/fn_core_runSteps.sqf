/*
    File: fn_core_runSteps.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Runs a list of steps one after the other with a pause between them, so that heavy work such as
        spawning is spread over frames instead of landing in one. Emptying the list cancels the steps
        that have not run yet.

    Parameter(s):
        _steps - Steps as [code, arguments], run in order [ARRAY, defaults to []]
        _interval - Seconds between two steps [NUMBER, defaults to 0.25]
        _delay - Seconds before the first step [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

params [
    ["_steps", [], [[]]],
    ["_interval", 0.25, [0]],
    ["_delay", 0, [0]]
];

[{
    params ["_steps", "_interval"];

    if (_steps isEqualTo []) exitWith {};

    (_steps deleteAt 0) params ["_code", ["_arguments", []]];

    _arguments call _code;

    [_steps, _interval, _interval] call KPLIB_fnc_core_runSteps;
}, [_steps, _interval], _delay] call CBA_fnc_waitAndExecute;
