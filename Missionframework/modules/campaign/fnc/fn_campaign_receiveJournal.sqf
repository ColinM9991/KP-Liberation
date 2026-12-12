/*
    File: fn_campaign_receiveJournal.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_campaign_event_journalReceived handler on clients. Shows the situation report and remembers the session the player joined.

    Parameter(s):
        _session     - Current session number [NUMBER, defaults to 0]
        _entries     - Journal events [ARRAY, defaults to []]
        _lastSession - Session number the player last joined [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_session", 0, [0]],
    ["_entries", [], [[]]],
    ["_lastSession", 0, [0]]
];

SVAR(journalEntries, _entries);
[] call KPLIB_fnc_campaign_showJournal;

if (_lastSession isEqualTo _session) exitWith {};

if (_entries isNotEqualTo []) then {
    [format [localize "STR_JOURNAL_NOTIFY", count _entries]] call CBA_fnc_notify;
};

missionProfileNamespace setVariable [JOURNAL_PROFILE_KEY, _session];
saveMissionProfileNamespace;
