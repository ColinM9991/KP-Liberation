/*
    File: fn_core_restoreDiary.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Recreates the Liberation diary records of the local player when the diary lost them.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


if (!hasInterface || {player diarySubjectExists DIARY_SUBJECT}) exitWith {};

private _records = GVAR(diaryRecords);

player createDiarySubject [DIARY_SUBJECT, localize "STR_DIARY_SUBJECT"];

{
    _records set [_x, player createDiaryRecord [DIARY_SUBJECT, _y]];
} forEach GVAR(diaryTexts);
