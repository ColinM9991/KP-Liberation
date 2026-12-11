/*
    File: fn_player_requestSquadAction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks a squad action as waiting for confirmation, or cancels the one that is waiting.

    Parameter(s):
        _action - "resupply", "remove", "deploy" or "" to cancel [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_action", "", [""]]
];

SVAR(squadAction, _action);

[] call KPLIB_fnc_player_updateSquadButtons;
