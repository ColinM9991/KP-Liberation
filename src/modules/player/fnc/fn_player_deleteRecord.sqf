/*
    File: fn_player_deleteRecord.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Deletes the persistence record of a player on the server. The respawn loadout is kept.

    Parameter(s):
        _uid - Steam id of the player [STRING, defaults to ""]
        _side - Side the player plays on [SIDE, defaults to sideUnknown]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_uid", "", [""]],
    ["_side", sideUnknown, [sideUnknown]]
];

if (_uid isEqualTo "") exitWith {};

GVAR(records) deleteAt ([_uid, _side] call KPLIB_fnc_player_getRecordKey);
