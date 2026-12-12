/*
    File: fn_command_addConnectedPlayers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives every connected player without permissions the default permissions.

    Parameter(s):
        None

    Returns:
        Nothing
*/

{
    [getPlayerUID _x, name _x] call KPLIB_fnc_command_addPlayer;
} forEach (allPlayers - (entities "HeadlessClient_F"));
