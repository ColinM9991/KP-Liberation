/*
    File: fn_command_startHighCommand.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the high command module for the commander once the commander slot is taken and keeps the commanded groups up to date.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

[{
    time > HIGHCOMMAND_START_DELAY && {alive ([] call KPLIB_fnc_command_getCommander)}
}, {
    private _commander = [] call KPLIB_fnc_command_getCommander;
    private _module = (createGroup sideLogic) createUnit ["HighCommand", [0, 0, 0], [], 0, "NONE"];

    publicVariable "BIS_HC_mainscope";
    _module synchronizeObjectsAdd [_commander];

    SVAR(highCommandModule, _module);
    SVAR(highCommander, _commander);

    [{!isNil "BIS_marta_mainscope"}, {
        private _colors = [MARTA_COLOR_EAST, MARTA_COLOR_WEST];

        BIS_marta_mainscope setVariable ["rules", [
            ["o_", _colors select (KPLIB_side_enemy isEqualTo west)],
            ["b_", _colors select (KPLIB_side_player isEqualTo west)],
            ["n_", [0, 0.5, 0, 1]],
            ["n_", [0.4, 0, 0.5, 1]]
        ], true];
    }] call CBA_fnc_waitUntilAndExecute;

    {
        [_x, {[] call KPLIB_fnc_command_requestHighCommandUpdate;}] call KPLIB_fnc_core_addMissionEventHandler;
    } forEach ["GroupCreated", "GroupDeleted", "EntityRespawned", "OnUserSelectedPlayer", "HandleDisconnect"];

    ["EntityKilled", {
        params ["_unit"];

        if ((side group _unit) isEqualTo KPLIB_side_player) then {
            [] call KPLIB_fnc_command_requestHighCommandUpdate;
        };
    }] call KPLIB_fnc_core_addMissionEventHandler;

    [{
        params ["", "_handle"];

        if (KPLIB_endgame > 0) exitWith {
            [_handle] call CBA_fnc_removePerFrameHandler;
        };

        [] call KPLIB_fnc_command_updateHighCommand;
    }, HIGHCOMMAND_INTERVAL] call CBA_fnc_addPerFrameHandler;

    ["High Command started", "HIGHCOMMAND"] call KPLIB_fnc_core_log;
}] call CBA_fnc_waitUntilAndExecute;
