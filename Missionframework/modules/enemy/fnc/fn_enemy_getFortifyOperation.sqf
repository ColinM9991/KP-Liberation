/*
    File: fn_enemy_getFortifyOperation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Builds the fortify operation, with which the commander spends spare budget on the garrison of a quiet sector near the front.

    Parameter(s):
        None

    Returns:
        Operation definition for KPLIB_fnc_enemy_registerOperation [HASHMAP]
*/

#include "..\defines.hpp"


createHashMapFromArray [
    ["cost", FORTIFY_COST],
    ["getPreparation", {FORTIFY_PREPARATION}],
    ["getTargets", {
        if (GVAR(budget) < FORTIFY_MIN_BUDGET) exitWith {[]};

        private _playerSectors = [] call KPLIB_fnc_campaign_getPlayerSectors;
        private _front = (_playerSectors apply {markerPos _x}) + ([] call KPLIB_fnc_fob_getFobs);
        private _candidates = KPLIB_sectors_all - _playerSectors - ([] call KPLIB_fnc_campaign_getActiveSectors);

        _candidates select {
            private _position = markerPos _x;

            (_front findIf {(_x distance2D _position) < FORTIFY_FRONT_RANGE}) > -1
        }
    }],
    ["getScore", {
        params [["_marker", "", [""]]];

        private _level = [_marker] call KPLIB_fnc_enemy_getFortification;

        if (
            _marker isEqualTo ""
            || {_level >= FORTIFY_MAX_LEVEL}
            || {_marker in ([] call KPLIB_fnc_campaign_getPlayerSectors)}
            || {_marker in ([] call KPLIB_fnc_campaign_getActiveSectors)}
        ) exitWith {0};

        private _index = COMMANDER_SECTOR_VALUES findIf {_marker in (_x select 0)};

        if (_index isEqualTo -1) exitWith {0};

        private _value = (COMMANDER_SECTOR_VALUES select _index) select 1;

        (_value / 4) * (1 + random 0.5) / (1 + _level)
    }],
    ["launch", {
        params [["_marker", "", [""]]];

        private _level = [_marker] call KPLIB_fnc_enemy_getFortification;

        if (
            _level >= FORTIFY_MAX_LEVEL
            || {_marker in ([] call KPLIB_fnc_campaign_getPlayerSectors)}
            || {_marker in ([] call KPLIB_fnc_campaign_getActiveSectors)}
        ) exitWith {false};

        GVAR(fortifications) set [_marker, _level + 1];

        true
    }]
]
