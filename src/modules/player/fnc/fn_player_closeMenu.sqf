/*
    File: fn_player_closeMenu.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Closes the start menu. Called by its buttons.

    Parameter(s):
        _showHowToPlay - Open the how to play pages afterwards [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_showHowToPlay", false, [false]]
];

SVAR(showHowToPlay, _showHowToPlay);

closeDialog 0;
