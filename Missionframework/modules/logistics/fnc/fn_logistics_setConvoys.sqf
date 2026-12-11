/*
    File: fn_logistics_setConvoys.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Replaces the logistic convoys after a change a player asked for and tells every machine.

    Parameter(s):
        _convoys - Convoy entries [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_convoys", [], [[]]]
];

PSVAR(convoys, _convoys);

["KPLIB_logistics_event_convoysChanged", [_convoys]] call CBA_fnc_globalEvent;
