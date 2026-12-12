/*
    File: fn_core_setDiaryRecord.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates or updates a record of the local player in the Liberation diary subject.

    Parameter(s):
        _id    - Identifier of the record [STRING, defaults to ""]
        _title - Title of the record [STRING, defaults to ""]
        _text  - Structured text of the record [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_id", "", [""]],
    ["_title", "", [""]],
    ["_text", "", [""]]
];

if (!hasInterface || {_id isEqualTo ""}) exitWith {};

[] call KPLIB_fnc_core_restoreDiary;

private _records = GVAR(diaryRecords);
private _record = _records getOrDefault [_id, diaryRecordNull];

if (isNull _record) then {
    _records set [_id, player createDiaryRecord [DIARY_SUBJECT, [_title, _text]]];
} else {
    player setDiaryRecordText [[DIARY_SUBJECT, _record], [_title, _text]];
};

GVAR(diaryTexts) set [_id, [_title, _text]];
