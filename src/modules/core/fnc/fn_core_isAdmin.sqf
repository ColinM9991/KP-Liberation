/*
    File: fn_core_isAdmin.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks on the server if a player is a logged-in or voted admin, or the host of the mission.

    Parameter(s):
        _player - Player to check [OBJECT, defaults to objNull]

    Returns:
        True if the player is an admin [BOOL]
*/

params [
    ["_player", objNull, [objNull]]
];

!isNull _player && {(admin (owner _player)) > 0 || {local _player && {hasInterface}}}
