/*
    File: fn_player_updateEndScreen.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the next page of statistics on the end screen.

    Parameter(s):
        _arguments - Statistic pages and the page to show [ARRAY]
        _handle    - Handle of the per frame handler, -1 for the first page [NUMBER]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params ["_arguments", "_handle"];
_arguments params ["_pages", "_page"];

if (!dialog) exitWith {
    if (_handle >= 0) then {
        [_handle] call CBA_fnc_removePerFrameHandler;
        [] call KPLIB_fnc_player_stopCinematic;
    };
};

private _entries = _pages select _page;
private _icon = END_SCREEN_PAGE_ICONS param [_page, UI_ICON_FOB];

ctrlSetText [END_SCREEN_IDC_PAGE, format ["%1 / %2", _page + 1, count _pages]];

for "_i" from 0 to (END_SCREEN_TILES - 1) do {
    private _entry = _entries param [_i, []];
    private _hasEntry = _entry isNotEqualTo [];

    {
        ctrlShow [_x + _i, _hasEntry];
    } forEach [END_SCREEN_IDC_TILE, END_SCREEN_IDC_ICON, END_SCREEN_IDC_VALUE, END_SCREEN_IDC_LABEL];

    if (_hasEntry) then {
        _entry params ["_label", "_value"];

        ctrlSetText [END_SCREEN_IDC_ICON + _i, _icon];
        ctrlSetText [END_SCREEN_IDC_VALUE + _i, str _value];
        ctrlSetText [END_SCREEN_IDC_LABEL + _i, _label];
    };
};

_arguments set [1, (_page + 1) % count _pages];
