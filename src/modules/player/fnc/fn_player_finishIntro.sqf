/*
    File: fn_player_finishIntro.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Ends the intro after the start menu closed. Either opens the how to play pages or stops the
        cinematic camera, and then lets the deploy dialog open.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (GVAR(showHowToPlay)) then {
    [{[] call KPLIB_fnc_player_openHowToPlay;}] call CBA_fnc_execNextFrame;
} else {
    [] call KPLIB_fnc_player_stopCinematic;
};

SVAR(introDone, true);

[] call KPLIB_fnc_player_awaitDeploy;
