/*
    File: fn_core_startRestartTimer.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the timed restart of a dedicated server. Announces the restart 30, 15 and 5 minutes and
        60 seconds ahead and then tries to restart the server on every check.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _duration = KPLIB_param_restart * 3600;

[format ["Restart timer set to %1 seconds", _duration], "RESTART"] call KPLIB_fnc_core_log;

[{
    params ["_arguments"];
    _arguments params ["_start", "_duration", "_warnings"];

    private _remaining = _duration - (diag_tickTime - _start);
    private _passed = _warnings select {_remaining < (_x select 0)};

    if (_passed isNotEqualTo []) then {
        (_passed select 0) params ["", "_notification", "_text"];

        ["KPLIB_core_event_notificationRequested", [_notification]] call CBA_fnc_globalEvent;
        [format ["%1 until server restart.", _text], "RESTART"] call KPLIB_fnc_core_log;
        _arguments set [2, _warnings - _passed];
    };

    if (_remaining < 0) then {
        [] call KPLIB_fnc_core_restartServer;
    };
}, RESTART_CHECK_INTERVAL, [diag_tickTime, _duration, RESTART_WARNINGS]] call CBA_fnc_addPerFrameHandler;
