/*
    File: fn_player_editLoadout.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Closes the loadout dialog and opens the arsenal.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

SVAR(lastLoadoutName, "");

closeDialog 0;

[{
    [] call KPLIB_fnc_player_openArsenalEditor;
}] call CBA_fnc_execNextFrame;
