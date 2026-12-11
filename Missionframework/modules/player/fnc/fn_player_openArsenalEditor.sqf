/*
    File: fn_player_openArsenalEditor.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the ACE or the vanilla arsenal on the player, whichever one the mission uses.

    Parameter(s):
        None

    Returns:
        Nothing
*/

if (KPLIB_ace && {KPLIB_param_arsenalType}) then {
    [player, player, false] call ace_arsenal_fnc_openBox;
} else {
    ["Open", false] spawn BIS_fnc_arsenal;
};
