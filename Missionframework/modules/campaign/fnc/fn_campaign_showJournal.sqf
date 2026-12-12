/*
    File: fn_campaign_showJournal.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Writes the journal events the client holds to the situation report in the diary, newest first.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _entries = +GVAR(journalEntries);
private _lines = [];
private _day = "";

reverse _entries;

{
    _x params ["", "_date", "_time", "_key", "_arguments"];

    if (_date isNotEqualTo _day) then {
        _day = _date;
        _lines pushBack (format ["<br/><font size='%1'>%2</font>", JOURNAL_HEADING_SIZE, _date]);
    };

    _lines pushBack (format ["%1  %2", _time, format ([localize _key] + _arguments)]);
} forEach _entries;

if (_lines isEqualTo []) then {
    _lines pushBack (localize "STR_JOURNAL_EMPTY");
};

[JOURNAL_RECORD, localize "STR_JOURNAL_TITLE", _lines joinString "<br/>"] call KPLIB_fnc_core_setDiaryRecord;
