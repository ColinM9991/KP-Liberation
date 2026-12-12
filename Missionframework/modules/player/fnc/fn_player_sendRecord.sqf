/*
    File: fn_player_sendRecord.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_player_event_recordRequested handler on the server. Sends a joining player the persistence record kept for them.

    Parameter(s):
        _unit - Unit of the player who joined [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]]
];

if (KPLIB_param_playerPersistence <= 0 || {isNull _unit}) exitWith {};

private _uid = getPlayerUID _unit;
private _side = side group _unit;
private _key = [_uid, _side] call KPLIB_fnc_player_getRecordKey;
private _record = GVAR(records) getOrDefault [_key, []];

if (_record isEqualTo []) exitWith {};

_record params [["_savedAt", 0], "", "", "", ["_respawnLoadout", []]];

if ((([] call KPLIB_fnc_player_getClockHours) - _savedAt) > KPLIB_param_playerPersistence) exitWith {
    [_uid, _side] call KPLIB_fnc_player_deleteRecord;
};

GVAR(respawnLoadouts) set [_key, _respawnLoadout];

["KPLIB_player_event_recordReceived", [_record], _unit] call CBA_fnc_targetEvent;
