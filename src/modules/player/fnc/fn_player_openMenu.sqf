/*
    File: fn_player_openMenu.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the start menu that ends the intro. Closing it in any way finishes the intro.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

SVAR(showHowToPlay, false);

if (!createDialog "liberation_menu") exitWith {
    [] call KPLIB_fnc_player_finishIntro;
};

(findDisplay MENU_IDD) displayAddEventHandler ["Unload", {
    [] call KPLIB_fnc_player_finishIntro;
}];
