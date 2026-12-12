/*
    File: fn_player_receiveRecord.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_player_event_recordReceived handler on the client. Keeps the persistence record for the deploy
        dialog and puts the respawn loadout of the last session back on.

    Parameter(s):
        _record - Persistence record of this player [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_record", [], [[]]]
];

if (_record isEqualTo [] || {player getVariable ["KPLIB_player_deployed", false]}) exitWith {};

_record params ["", "", "", "", ["_respawnLoadout", []]];

SVAR(record, _record);

if (_respawnLoadout isNotEqualTo []) then {
    SVAR(respawnLoadout, _respawnLoadout);
    player setUnitLoadout [_respawnLoadout, true];
};
