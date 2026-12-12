/*
    File: fn_intel_rewardDefence.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Rewards the players with intel when the FOB or sector an intercepted raid was sent against is still theirs.

    Parameter(s):
        _position - Position the raid was sent against [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

private _fob = [_position] call KPLIB_fnc_fob_getNearest;
private _isHeld = (_fob isNotEqualTo [] && {(_fob distance2D _position) < DEFENCE_RADIUS})
    || {(([] call KPLIB_fnc_campaign_getPlayerSectors) findIf {((markerPos _x) distance2D _position) < DEFENCE_RADIUS}) > -1};

if (!_isHeld) exitWith {};

private _place = markerText ([WARNING_SECTOR_RANGE, _position] call KPLIB_fnc_campaign_getNearestSector);

[[["intel", DEFENCE_INTEL]]] call KPLIB_fnc_intel_applyRewards;
["KPLIB_intel_event_warningIssued", ["STR_INTEL_DEFENDED", [_place, DEFENCE_INTEL]]] call CBA_fnc_globalEvent;
