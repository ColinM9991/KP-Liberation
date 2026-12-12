/*
    File: fn_player_startIntro.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the intro: the cinematic camera, the intro titles if they are enabled, and then the
        start menu.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

[] call KPLIB_fnc_player_startCinematic;

if (!KPLIB_param_introCinematic) exitWith {
    [] call KPLIB_fnc_player_openMenu;
};

[{cutRsc ["intro1", "PLAIN", 1, true];}, [], INTRO_FIRST_TITLE_DELAY] call CBA_fnc_waitAndExecute;
[{cutRsc ["intro2", "PLAIN", 1, true];}, [], INTRO_SECOND_TITLE_DELAY] call CBA_fnc_waitAndExecute;
[{[] call KPLIB_fnc_player_openMenu;}, [], INTRO_MENU_DELAY] call CBA_fnc_waitAndExecute;
