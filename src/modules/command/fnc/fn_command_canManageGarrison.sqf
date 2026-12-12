/*
    File: fn_command_canManageGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks on the server if a player may change the garrison of a sector.

    Parameter(s):
        _player - Player [OBJECT, defaults to objNull]
        _marker - Sector marker [STRING, defaults to ""]

    Returns:
        True if the player may manage the garrison [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_player", objNull, [objNull]],
    ["_marker", "", [""]]
];

alive _player
&& {_marker isNotEqualTo ""}
&& {([_player] call KPLIB_fnc_command_getGarrisonSector) isEqualTo _marker}
&& {[_player] call KPLIB_fnc_command_hasDirectAccess || {[_player, "garrison"] call KPLIB_fnc_command_playerHasPermission}}
