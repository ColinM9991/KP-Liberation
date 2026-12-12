/*
    File: fn_campaign_start.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates one namespace per sector and starts the sector state machine.
        Runs on the server once the save is loaded.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _sectorsByMarker = createHashMap;

private _sectors = KPLIB_sectors_all apply {
    private _sector = [] call CBA_fnc_createNamespace;
    _sector setVariable ["KPLIB_campaign_marker", _x];
    _sector setVariable ["KPLIB_campaign_position", markerPos _x];
    _sectorsByMarker set [_x, _sector];
    _sector
};

SVAR(sectors, _sectors);
SVAR(sectorsByMarker, _sectorsByMarker);
SVAR(nextSectorScan, 0);
SVAR(sectorMachine, [] call KPLIB_fnc_campaign_createSectorMachine);

[] call KPLIB_fnc_campaign_spawnTowers;

[format ["Sector state machine started for %1 sectors", count _sectors], "CAMPAIGN"] call KPLIB_fnc_core_log;
