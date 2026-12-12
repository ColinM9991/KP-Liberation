/*
    File: fn_player_confirmSquadAction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Runs the squad action that is waiting for confirmation on the selected squad member.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _action = GVAR(squadAction);
private _member = GVAR(squadSelected);

SVAR(squadAction, "");

if ([_member] call KPLIB_fnc_player_canManageSquadMember) then {
    switch (_action) do {
        case "resupply": {
            [_member] call KPLIB_fnc_player_resupplySquadMember;
        };
        case "remove": {
            deleteVehicle _member;
            hint localize "STR_REMOVE_OK";
        };
        case "deploy": {
            [_member] call KPLIB_fnc_player_deployOnSquadMember;
        };
    };
};

[] call KPLIB_fnc_player_updateSquad;
