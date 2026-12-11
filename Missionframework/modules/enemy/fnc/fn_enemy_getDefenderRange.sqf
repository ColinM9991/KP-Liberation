/*
    File: fn_enemy_getDefenderRange.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the distance at which players make the defenders of a sector leave their positions.
        It grows with the share of player units in the sector and is kept for half an interval, so
        all defenders of a sector share one count per pass.

    Parameter(s):
        _sector - Defended sector, "" for none [STRING, defaults to ""]

    Returns:
        Distance in metres [NUMBER]
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

(GVAR(defenderRanges) getOrDefault [_sector, [NEVER, 0]]) params ["_validUntil", "_cachedRange"];

if (CBA_missionTime < _validUntil) exitWith {_cachedRange};

private _ratio = DEFENDER_DEFAULT_RATIO;

if (_sector isNotEqualTo "") then {
    _ratio = [_sector] call KPLIB_fnc_campaign_getPlayerRatio;
};

private _range = floor (linearConversion [0, 1, _ratio, 0, KPLIB_range_sectorCapture * DEFENDER_RANGE_SHARE, true]);

GVAR(defenderRanges) set [_sector, [CBA_missionTime + DEFENDER_INTERVAL / 2, _range]];

_range
