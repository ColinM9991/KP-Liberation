/*
    File: fn_core_processWork.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Runs the work queue for one frame: takes one step from each queued list in turn until the frame
        budget is spent, and always at least one step. Stops itself when no list is left.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _lists = GVAR(workLists);
private _deadline = diag_tickTime + WORK_FRAME_BUDGET;

while {_lists isNotEqualTo [] && {diag_tickTime < _deadline}} do {
    private _steps = _lists deleteAt 0;

    if (_steps isNotEqualTo []) then {
        (_steps deleteAt 0) params ["_code", ["_arguments", []]];

        _arguments call _code;

        if (_steps isNotEqualTo []) then {
            _lists pushBack _steps;
        };
    };
};

if (_lists isEqualTo []) then {
    [GVAR(workHandler)] call CBA_fnc_removePerFrameHandler;
    SVAR(workHandler, -1);
};
