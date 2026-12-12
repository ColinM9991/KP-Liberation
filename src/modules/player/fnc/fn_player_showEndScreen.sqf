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
private _pages = END_SCREEN_PAGES apply {
    _x apply {
        _x params ["_key", "_stat"];

        [((localize _key) splitString ":") select 0, round (_values getOrDefault [_stat, 0])]
    }
};

[] call KPLIB_fnc_player_startCinematic;
createDialog "KPLIB_player_endScreen";

ctrlSetText [END_SCREEN_IDC_PLAYTIME, format [
    localize "STR_STATS_PLAYTIME", floor (_playtime / 86400), floor ((_playtime % 86400) / 3600), floor ((_playtime % 3600) / 60), _playtime % 60
]];

[KPLIB_fnc_player_updateEndScreen, END_SCREEN_PAGE_DELAY, [_pages, 0]] call CBA_fnc_addPerFrameHandler;
[[_pages, 0], -1] call KPLIB_fnc_player_updateEndScreen;
