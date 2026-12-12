/*
    File: fn_player_handleDisconnect.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        HandleDisconnect handler on the server. Stores the persistence record of the player who leaves.

    Parameter(s):
        _unit - Unit the player leaves behind [OBJECT, defaults to objNull]
        _id - Network id of the player, not used [NUMBER]
        _uid - Steam id of the player [STRING, defaults to ""]

    Returns:
        false, so the unit is not kept as AI [BOOL]
*/

params [
    ["_unit", objNull, [objNull]],
    "",
    ["_uid", "", [""]]
];

if (KPLIB_param_playerPersistence > 0) then {
    [_unit, _uid, true] call KPLIB_fnc_player_saveRecord;
};

false
