/*
    File: fn_player_showEndScreen.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the end screen of the campaign: a cinematic camera behind a dialog that types out the
        campaign statistics page by page.

    Parameter(s):
        _stats - Statistics as [name, value] pairs [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_stats", [], [[]]]
];

private _values = createHashMapFromArray _stats;
private _playtime = _values getOrDefault ["stats_playtime", 0];
private _steps = [
    ["wait", END_SCREEN_INTRO_DELAY],
    ["type", END_SCREEN_IDC_PLAYTIME, format [
        localize "STR_STATS_PLAYTIME", floor (_playtime / 86400), floor ((_playtime % 86400) / 3600), floor ((_playtime % 3600) / 60), _playtime % 60
    ]],
    ["wait", END_SCREEN_LINE_DELAY + END_SCREEN_INTRO_DELAY]
];

{
    private _lastLine = count _x - 1;

    {
        _x params ["_key", "_stat"];

        _steps pushBack ["type", END_SCREEN_IDCS_LINES select _forEachIndex, format [localize _key, round (_values getOrDefault [_stat, 0])]];
        _steps pushBack ["wait", [END_SCREEN_LINE_DELAY, END_SCREEN_PAGE_DELAY] select (_forEachIndex isEqualTo _lastLine)];
    } forEach _x;

    _steps pushBack ["clear"];
    _steps pushBack ["wait", END_SCREEN_CLEAR_DELAY];
} forEach END_SCREEN_PAGES;

{
    _x params ["_idc", "_key"];

    _steps pushBack ["type", _idc, localize _key];
    _steps pushBack ["wait", END_SCREEN_LINE_DELAY];
} forEach END_SCREEN_CLOSING;

[] call KPLIB_fnc_player_startCinematic;
createDialog "KPLIB_player_endScreen";

[KPLIB_fnc_player_updateEndScreen, END_SCREEN_TYPE_INTERVAL, [_steps, 0, 0]] call CBA_fnc_addPerFrameHandler;
