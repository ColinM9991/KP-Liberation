/*
    File: fn_logistics_updateConvoys.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Advances every logistic convoy by one step: loading, unloading, travelling or aborting. Runs
        once a minute on the server while players are connected.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (KPLIB_endgame isNotEqualTo 0) exitWith {};

private _convoys = +PGVAR(convoys, []);

if (_convoys isEqualTo [] || {([] call KPLIB_fnc_core_getPlayerCount) == 0}) exitWith {};

{
    switch (_x select CONVOY_STATUS) do {
        case STATUS_AT_A;
        case STATUS_AT_B: {[_x] call KPLIB_fnc_logistics_processStop;};
        case STATUS_TO_B;
        case STATUS_TO_A: {[_x] call KPLIB_fnc_logistics_processTravel;};
        case STATUS_ABORT_A;
        case STATUS_ABORT_B: {[_x] call KPLIB_fnc_logistics_processAbort;};
    };

    if (KPLIB_logistic_debug) then {
        [format ["Logistic Group Update: %1", _x], "LOGISTIC"] call KPLIB_fnc_core_log;
    };
} forEach _convoys;

[_convoys] call KPLIB_fnc_logistics_setConvoys;
