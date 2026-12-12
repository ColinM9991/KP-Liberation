/*
    File: fn_player_broadcastTeamColors.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Publishes the team colours the player assigned to the units of their group, so other players
        see them on name tags.

    Parameter(s):
        None

    Returns:
        Nothing
*/

if (!local group player) exitWith {};

{
    private _team = assignedTeam _x;

    if ((_x getVariable ["KPLIB_squad_color", "MAIN"]) isNotEqualTo _team) then {
        _x setVariable ["KPLIB_squad_color", _team, true];
    };
} forEach units group player;
