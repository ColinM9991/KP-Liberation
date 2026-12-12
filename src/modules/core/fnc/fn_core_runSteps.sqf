/*
    File: fn_core_runSteps.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Queues a list of steps on the work queue, which spreads them over frames.

    Parameter(s):
        _steps - Steps as [code, arguments], run in order [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_steps", [], [[]]]
];

if (_steps isEqualTo []) exitWith {};

GVAR(workLists) pushBack _steps;

if (GVAR(workHandler) isEqualTo -1) then {
    private _handler = [KPLIB_fnc_core_processWork, 0] call CBA_fnc_addPerFrameHandler;

    SVAR(workHandler, _handler);
};
