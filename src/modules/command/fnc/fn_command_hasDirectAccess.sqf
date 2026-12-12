/*
    File: fn_command_hasDirectAccess.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks on the server if a player may manage permissions, garrisons and other commander tools.

    Parameter(s):
        _player - Player to check [OBJECT, defaults to objNull]

    Returns:
        True if the player has commander access [BOOL]
*/

params [
    ["_player", objNull, [objNull]]
];

!isNull _player && {
    (getPlayerUID _player) in KPLIB_whitelist_cmdrActions
    || {_player isEqualTo ([] call KPLIB_fnc_command_getCommander)}
    || {[_player] call KPLIB_fnc_core_isAdmin}
}
