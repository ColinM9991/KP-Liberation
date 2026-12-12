/*
    File: fn_campaign_addJournalEntry.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds an event to the campaign journal on the server and sends it to all players.

    Parameter(s):
        _key       - Stringtable key of the event text [STRING, defaults to ""]
        _arguments - Texts for the placeholders of the event text [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_key", "", [""]],
    ["_arguments", [], [[]]]
];

if (!isServer || {_key isEqualTo ""}) exitWith {};

systemTime params ["_year", "_month", "_day", "_hour", "_minute"];

private _date = format ["%1-%2-%3", _year, [_month, 2] call CBA_fnc_formatNumber, [_day, 2] call CBA_fnc_formatNumber];
private _time = format ["%1:%2", [_hour, 2] call CBA_fnc_formatNumber, [_minute, 2] call CBA_fnc_formatNumber];
private _entry = [GVAR(session), _date, _time, _key, _arguments];
private _journal = GVAR(journal);

_journal pushBack _entry;
_journal deleteRange [0, ((count _journal) - JOURNAL_LIMIT) max 0];

["KPLIB_campaign_event_journalAdded", [_entry]] call CBA_fnc_globalEvent;
