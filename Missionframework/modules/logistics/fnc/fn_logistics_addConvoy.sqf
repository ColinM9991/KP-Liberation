/*
    File: fn_logistics_addConvoy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds a new logistic convoy without trucks on the server.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _convoys = +PGVAR(convoys, []);
private _convoy = [[count _convoys] call KPLIB_fnc_core_getMilitaryId, 0];

_convoy resize (CONVOY_FLAG + 1);
[_convoy] call KPLIB_fnc_logistics_resetConvoy;
_convoys pushBack _convoy;

[_convoys] call KPLIB_fnc_logistics_setConvoys;
