/*
    File: fn_campaign_appendJournal.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_campaign_event_journalAdded handler on clients. Adds a new event to the situation report.

    Parameter(s):
        _entry - Journal event [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_entry", [], [[]]]
];

private _entries = GVAR(journalEntries);

if (isNil "_entries" || {_entry isEqualTo []}) exitWith {};

_entries pushBack _entry;
[] call KPLIB_fnc_campaign_showJournal;
