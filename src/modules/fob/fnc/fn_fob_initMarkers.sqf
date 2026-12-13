/*
    File: fn_fob_initMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the FOB and FOB attack map markers and updates them when the server reports a change. Runs on every machine with an interface.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

SVAR(fobMarkers, []);
SVAR(markedFobs, []);

[PGVAR(fobs, [])] call KPLIB_fnc_fob_updateMarkers;
[ATTACK_MARKER_PREFIX, PGVAR(attacks, [])] call KPLIB_fnc_core_showAttackMarkers;

["KPLIB_fob_event_fobsChanged", {
    params [["_fobs", [], [[]]]];

    [_fobs] call KPLIB_fnc_fob_updateMarkers;
}] call CBA_fnc_addEventHandler;

["KPLIB_fob_event_attacksChanged", {
    params [["_attacks", [], [[]]]];

    [ATTACK_MARKER_PREFIX, _attacks] call KPLIB_fnc_core_showAttackMarkers;
}] call CBA_fnc_addEventHandler;
