/*
    File: fn_civilian_updateCivilAffairs.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Raises the standing of the players in towns near a FOB with a civil affairs office and lets it fade elsewhere.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _offices = ([] call KPLIB_fnc_fob_getFobs) select {["civilAffairs", _x] call KPLIB_fnc_fob_hasUpgrade};
private _points = GVAR(civilAffairs);

{
    private _position = markerPos _x;
    private _current = _points getOrDefault [_x, 0];
    private _isCovered = (_offices findIf {(_x distance2D _position) < CIVIL_AFFAIRS_RANGE}) > -1;
    private _next = [(_current - CIVIL_AFFAIRS_STEP) max 0, (_current + CIVIL_AFFAIRS_STEP) min CIVIL_AFFAIRS_CAP] select _isCovered;

    if (_next > 0) then {
        _points set [_x, _next];
    } else {
        _points deleteAt _x;
    };

    if (_next isEqualTo CIVIL_AFFAIRS_CAP && {_current < CIVIL_AFFAIRS_CAP}) then {
        ["STR_JOURNAL_CIVIL_AFFAIRS", [markerText _x]] call KPLIB_fnc_campaign_addJournalEntry;
    };
} forEach (KPLIB_sectors_capital + KPLIB_sectors_city);
