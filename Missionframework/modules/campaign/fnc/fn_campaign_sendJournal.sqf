/*
    File: fn_campaign_sendJournal.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_campaign_event_journalRequested handler on the server. Sends a player the journal events since the session they last joined.

    Parameter(s):
        _player      - Player who asks for the journal [OBJECT, defaults to objNull]
        _lastSession - Session number the player last joined [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_player", objNull, [objNull]],
    ["_lastSession", 0, [0]]
];

if (isNull _player) exitWith {};

private _session = GVAR(session);

if (_lastSession > _session) then {
    _lastSession = 0;
};

private _entries = GVAR(journal) select {(_x select 0) >= _lastSession};

_entries = _entries select [((count _entries) - JOURNAL_BRIEF_LIMIT) max 0];

["KPLIB_campaign_event_journalReceived", [_session, _entries, _lastSession], _player] call CBA_fnc_targetEvent;
