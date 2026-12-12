/*
    File: fn_civilian_rewardLiberation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives the reputation for liberating a town, less a penalty for every building destroyed in the fight.

    Parameter(s):
        _sector - Captured sector [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

private _isCapital = ([_sector] call KPLIB_fnc_campaign_getSectorType) isEqualTo "capital";

if (!_isCapital && {([_sector] call KPLIB_fnc_campaign_getSectorType) isNotEqualTo "city"}) exitWith {};

private _destroyed = 0;

if (_sector in GVAR(sectorBuildings)) then {
    _destroyed = (GVAR(sectorBuildings) get _sector) - ([_sector] call KPLIB_fnc_civilian_countBuildings);
};

["stats_civilian_buildings_destroyed", _destroyed] call KPLIB_fnc_campaign_addStat;

if (_destroyed > 0) then {
    ["KPLIB_civilian_event_message", ["STR_CR_BUILDINGMSG", [_destroyed]]] call CBA_fnc_globalEvent;
};

private _penalty = _destroyed * KPLIB_cr_building_penalty;
private _gain = KPLIB_cr_sector_gain * ([1, 2] select _isCapital);

[_gain - _penalty, _sector] call KPLIB_fnc_civilian_changeReputation;

[format ["Civilian sector %1 (%2) captured. Penalty: %3", markerText _sector, _sector, _penalty], "CIVREP"] call KPLIB_fnc_core_log;
