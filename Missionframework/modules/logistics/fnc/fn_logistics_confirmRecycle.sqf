/*
    File: fn_logistics_confirmRecycle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Closes the recycle dialog and asks the server to recycle the object it was opened for.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

closeDialog 0;

private _object = GVAR(recycleTarget);

if (!alive _object) exitWith {};

["KPLIB_logistics_event_recycleRequested", [_object, player]] call CBA_fnc_serverEvent;
