/*
    File: fn_command_requestZeus.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Asks the server to assign a Zeus module to a player.

    Parameter(s):
        _player - Player who becomes Zeus [OBJECT, defaults to player]

    Returns:
        Nothing
*/

params [
    ["_player", player, [objNull]]
];

["KPLIB_command_event_zeusRequested", [_player, KPLIB_param_zeusLimited]] call CBA_fnc_serverEvent;
