/*
    File: fn_core_restartServer.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Restarts the dedicated server with the server command password from the userconfig folder.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

["Restart timeout elapsed, attempting server shutdown.", "RESTART"] call KPLIB_fnc_core_log;

private _password = call compile preprocessFileLineNumbers RESTART_PASSWORD_FILE;
private _command = ["#restart", "#restartserver"] select ((productVersion select 6) isEqualTo "Windows");
private _result = ["Shutdown failed!", "Shutting down server!"] select (_password serverCommand _command);

[_result, "RESTART"] call KPLIB_fnc_core_log;
