/*
    File: fn_persistence_requestSave.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Saves the campaign shortly after a major change, folding several changes into one save.

    Parameter(s):
        None

    Returns:
        Nothing [NIL]
*/

#include "..\defines.hpp"

if (!isServer || {GVAR(isSavePending)}) exitWith {};

SVAR(isSavePending, true);

[{
    SVAR(isSavePending, false);
    [] call KPLIB_fnc_persistence_save;
}, [], SAVE_EVENT_DELAY] call CBA_fnc_waitAndExecute;
