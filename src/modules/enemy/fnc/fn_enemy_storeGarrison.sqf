/*
    File: fn_enemy_storeGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_enemy_event_garrisonReported handler on the server. Keeps the losses of a garrison for the next time its sector activates.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]
        _survival - Share of the infantry that is left [NUMBER, defaults to 1]
        _vehicles - Classnames of the vehicles that are left [ARRAY, defaults to []]
        _vehiclesLost - True if any vehicle was lost [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]],
    ["_survival", 1, [0]],
    ["_vehicles", [], [[]]],
    ["_vehiclesLost", false, [false]]
];

if (_marker isEqualTo "" || {[_marker] call KPLIB_fnc_campaign_isPlayerSector}) exitWith {};

private _record = GVAR(garrisonRecords) getOrDefault [_marker, []];

if (_record isEqualTo [] && {_survival >= 1} && {!_vehiclesLost}) exitWith {};

_record params [["_factor", 1, [0]]];

private _updated = [_factor * _survival, _vehicles, true];

GVAR(garrisonRecords) set [_marker, _updated];

if (KPLIB_sectorspawn_debug) then {
    [format ["Sector %1 garrison left at %2 percent with %3 vehicles", markerText _marker, round (100 * (_updated select 0)), count _vehicles], "SECTORSPAWN"] call KPLIB_fnc_core_log;
};
