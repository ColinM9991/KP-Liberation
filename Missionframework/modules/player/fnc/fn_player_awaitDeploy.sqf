/*
    File: fn_player_awaitDeploy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Waits until the player needs the deploy dialog and opens it. That is the case after a redeploy
        request or while they stand at the respawn point, on foot and with no dialog or cinematic
        camera in the way.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

[
    {
        (GVAR(forceRedeploy) || {(player distance markerPos KPLIB_respawn_marker) < DEPLOY_TRIGGER_RADIUS})
        && {alive player}
        && {isNull objectParent player}
        && {!dialog}
        && {!GVAR(cinematicActive)}
    },
    {[] call KPLIB_fnc_player_openDeploy;}
] call CBA_fnc_waitUntilAndExecute;
