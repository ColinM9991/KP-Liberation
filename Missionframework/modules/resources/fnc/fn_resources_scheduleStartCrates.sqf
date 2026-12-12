/*
    File: fn_resources_scheduleStartCrates.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_fob_event_built handler. Schedules the drop of the start crates at the first FOB of a
        fresh campaign. With the tutorial running, the drop waits for the tutorial to reach it.

    Parameter(s):
        _position - Position of the new FOB [POSITION, defaults to [0, 0, 0]]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

if !(GVAR(startCratesPending)) exitWith {};

SVAR(startCratesPending, false);

if (KPLIB_param_tutorial && {[TUTORIAL_FOB_TASK] call BIS_fnc_taskExists}) exitWith {
    [{[TUTORIAL_FOB_BUILT_TASK] call BIS_fnc_taskCompleted}, {
        [KPLIB_fnc_resources_dropStartCrates, _this, START_CRATE_TUTORIAL_DELAY] call CBA_fnc_waitAndExecute;
    }, [_position]] call CBA_fnc_waitUntilAndExecute;
};

[KPLIB_fnc_resources_dropStartCrates, [_position], START_CRATE_DELAY] call CBA_fnc_waitAndExecute;
