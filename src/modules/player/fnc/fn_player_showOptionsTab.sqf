/*
    File: fn_player_showOptionsTab.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows one tab of the player options dialog.

    Parameter(s):
        _display - Options dialog [DISPLAY, defaults to displayNull]
        _index - Tab index [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_display", displayNull, [displayNull]],
    ["_index", 0, [0]]
];

if (isNull _display) exitWith {};

{
    (_display displayCtrl _x) ctrlShow (_forEachIndex isEqualTo _index);

    private _tab = _display displayCtrl (OPTIONS_IDC_TAB_FIRST + _forEachIndex);
    _tab ctrlSetTextColor ([OPTIONS_TAB_COLOR_IDLE, OPTIONS_TAB_COLOR_ACTIVE] select (_forEachIndex isEqualTo _index));
} forEach OPTIONS_IDCS_PAGES;

private _tab = _display displayCtrl (OPTIONS_IDC_TAB_FIRST + _index);
private _marker = _display displayCtrl OPTIONS_IDC_TAB_MARKER;
(ctrlPosition _tab) params ["_tabX", "", "_tabWidth"];
(ctrlPosition _marker) params ["", "_markerY", "", "_markerHeight"];

_marker ctrlSetPosition [_tabX, _markerY, _tabWidth, _markerHeight];
_marker ctrlCommit 0.15;
