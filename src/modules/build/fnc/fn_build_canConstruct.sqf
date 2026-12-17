/*
    File: fn_build_canConstruct.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-16
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks whether a player may build or edit objects.

    Parameter(s):
        _player - Requesting player [OBJECT, defaults to objNull]

    Returns:
        True if the player has construction permission or direct access [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_player", objNull, [objNull]]
];

if (!alive _player) exitWith {false};

[_player] call KPLIB_fnc_command_hasDirectAccess
|| {[_player, BUILD_PERMISSION_CONSTRUCTION] call KPLIB_fnc_command_playerHasPermission}
