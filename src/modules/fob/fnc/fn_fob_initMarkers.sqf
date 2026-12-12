/*
    File: fn_fob_initMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Keeps the map markers of attacked FOBs up to date. Runs on every machine with an interface.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

SVAR(fobMarkers, []);
SVAR(markedFobs, []);

[{
    private _fobs = PGVAR(fobs, []);

    if (_fobs isNotEqualTo GVAR(markedFobs)) then {
        [_fobs] call KPLIB_fnc_fob_updateMarkers;
    };

    [ATTACK_MARKER_PREFIX, PGVAR(attacks, [])] call KPLIB_fnc_core_updateAttackMarkers;
}, MARKER_UPDATE_INTERVAL] call CBA_fnc_addPerFrameHandler;
