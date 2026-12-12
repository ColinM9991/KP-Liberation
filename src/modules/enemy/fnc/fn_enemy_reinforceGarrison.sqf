/*
    File: fn_enemy_reinforceGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Brings the recorded garrison of an enemy sector closer to full strength.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]
        _share - Share of a full garrison to add [NUMBER, defaults to 0]

    Returns:
        The garrison was reinforced [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]],
    ["_share", 0, [0]]
];

if (_marker isEqualTo "" || {[_marker] call KPLIB_fnc_campaign_isPlayerSector}) exitWith {false};

private _record = GVAR(garrisonRecords) getOrDefault [_marker, []];

if (_record isEqualTo []) exitWith {false};

private _factor = (_record select 0) + _share;

if (_factor >= 1) then {
    GVAR(garrisonRecords) deleteAt _marker;
} else {
    _record set [0, _factor];
};

true
