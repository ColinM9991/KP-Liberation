/*
    File: fn_resources_requestUpdate.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Recalculates the FOB resources shortly after something changed, once for a burst of changes.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (
    !isServer
    || {!(missionNamespace getVariable ["KPLIB_saveLoaded", false])}
    || {KPLIB_resourcesLogic getVariable ["updatePending", false]}
) exitWith {};

SVAR(updatePending, true);

[{
    SVAR(updatePending, false);
    [] call KPLIB_fnc_resources_update;
}, [], UPDATE_REQUEST_DELAY] call CBA_fnc_waitAndExecute;
