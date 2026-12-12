/*
    File: fn_intel_rewardCourier.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Pays out the courier intercept mission: intel and the position of every enemy installation.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

{
    [_x select 1] call KPLIB_fnc_enemy_revealInstallation;
} forEach ([] call KPLIB_fnc_enemy_getInstallations);

SVAR(courier, []);

["KPLIB_intel_event_warningIssued", ["STR_SECONDARY_COURIER_DONE", [COURIER_INTEL]]] call CBA_fnc_globalEvent;
[MISSION_COURIER, "", [["intel", COURIER_INTEL]]] call KPLIB_fnc_intel_finishMission;
