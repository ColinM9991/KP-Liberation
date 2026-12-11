/*
    File: fn_build_requestFob.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Action of the FOB box and FOB truck: checks that a FOB may be built at the position of the player and starts the build mode for the FOB building.
        A FOB needs a free FOB slot and enough distance to every other FOB and to every sector.

    Parameter(s):
        _fobBox - FOB box or truck the action was used on [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_fobBox", objNull, [objNull]]
];

private _fobs = [] call KPLIB_fnc_fob_getFobs;

if (count _fobs >= KPLIB_param_maxFobs) exitWith {
    hint format [localize "STR_HINT_FOBS_EXCEEDED", KPLIB_param_maxFobs];
};

private _fobDistances = _fobs apply {player distance _x};

if ((_fobDistances findIf {_x < BUILD_FOB_MIN_FOB_DISTANCE}) isNotEqualTo -1) exitWith {
    hint format [localize "STR_FOB_BUILDING_IMPOSSIBLE", BUILD_FOB_MIN_FOB_DISTANCE, floor (selectMin _fobDistances)];
};

private _minSectorDistance = KPLIB_range_sectorCapture + KPLIB_range_fob;
private _sectorDistances = KPLIB_sectors_all apply {player distance (markerPos _x)};

if ((_sectorDistances findIf {_x < _minSectorDistance}) isNotEqualTo -1) exitWith {
    hint format [localize "STR_FOB_BUILDING_IMPOSSIBLE_SECTOR", floor _minSectorDistance, floor (selectMin _sectorDistances)];
};

FOB_build_in_progress = true;
publicVariable "FOB_build_in_progress";

["KPLIB_build_event_fobBuildRequested", _fobBox] call CBA_fnc_localEvent;
