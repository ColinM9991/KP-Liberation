/*
    File: fn_fob_checkPlacement.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-16
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks the FOB limit and the distance from existing FOBs and sectors.

    Parameter(s):
        _position - Proposed FOB position [ARRAY, defaults to []]

    Returns:
        Hint key and arguments, or an empty array if placement is allowed [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_position", [], [[]], [2, 3]]
];

private _fobs = [] call KPLIB_fnc_fob_getFobs;

if (count _fobs >= KPLIB_param_maxFobs) exitWith {
    ["STR_HINT_FOBS_EXCEEDED", [KPLIB_param_maxFobs]]
};

private _distances = _fobs apply {_position distance2D _x};

if (_distances isNotEqualTo [] && {selectMin _distances < FOB_MIN_DISTANCE}) exitWith {
    ["STR_FOB_BUILDING_IMPOSSIBLE", [FOB_MIN_DISTANCE, floor (selectMin _distances)]]
};

private _minimum = KPLIB_range_sectorCapture + KPLIB_range_fob;
private _sectorDistances = KPLIB_sectors_all apply {_position distance2D markerPos _x};

if (_sectorDistances isNotEqualTo [] && {selectMin _sectorDistances < _minimum}) exitWith {
    ["STR_FOB_BUILDING_IMPOSSIBLE_SECTOR", [floor _minimum, floor (selectMin _sectorDistances)]]
};

[]
