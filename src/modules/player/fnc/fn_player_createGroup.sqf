/*
    File: fn_player_createGroup.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Moves the player into a new group of their own.

    Parameter(s):
        None

    Returns:
        Nothing
*/

[player] join (createGroup [side group player, true]);
