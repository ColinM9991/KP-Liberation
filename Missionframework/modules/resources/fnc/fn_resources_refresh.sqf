/*
    File: fn_resources_refresh.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Recalculates the FOB resources and the unit and aircraft counts right away instead of waiting for
        the next timed update. Call it on the server after something changed them: a build, a recycle,
        a FOB gained or lost. Does nothing until the save is loaded.

    Parameter(s):
        None

    Returns:
        Nothing
*/

if !(missionNamespace getVariable ["KPLIB_saveLoaded", false]) exitWith {};

[] call KPLIB_fnc_resources_update;
[] call KPLIB_fnc_resources_updateCounts;
