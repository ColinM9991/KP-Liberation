/*
    File: fn_enemy_redirectBattlegroups.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends every battlegroup to the player FOB or sector that is nearest to it now. Called when the
        front line has moved.

    Parameter(s):
        None

    Returns:
        Nothing
*/

{
    [_x] call KPLIB_fnc_enemy_directBattlegroup;
} forEach (allGroups select {_x getVariable ["KPLIB_isBattleGroup", false]});
