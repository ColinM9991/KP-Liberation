/*
    File: fn_command_requestHighCommandUpdate.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Updates high command shortly after something changed, once for a burst of changes.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (KPLIB_commandLogic getVariable ["highCommandUpdatePending", false]) exitWith {};

SVAR(highCommandUpdatePending, true);

[{
    SVAR(highCommandUpdatePending, false);
    [] call KPLIB_fnc_command_updateHighCommand;
}, [], HIGHCOMMAND_UPDATE_DELAY] call CBA_fnc_waitAndExecute;
