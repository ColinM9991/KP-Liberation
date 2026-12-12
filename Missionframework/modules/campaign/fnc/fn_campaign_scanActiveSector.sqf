/*
    File: fn_campaign_scanActiveSector.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Updates who controls an active sector and pushes its despawn time back while players are around.
        The despawn delay grows by a minute for every minute the sector is active beyond the first five, up to the configured maximum.

    Parameter(s):
        _sector - Sector namespace [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", locationNull, [locationNull]]
];

if !(SECTOR_SCAN_DUE(_sector)) exitWith {};

SECTOR_SCHEDULE_SCAN(_sector);

private _marker = SECTOR_MARKER(_sector);
private _position = markerPos _marker;
private _captureRadius = [KPLIB_range_sectorCapture, KPLIB_range_sectorCapture * CAPITAL_CAPTURE_RADIUS_FACTOR] select (_marker in KPLIB_sectors_capital);

_sector setVariable ["KPLIB_campaign_owner", [_position, _captureRadius] call KPLIB_fnc_campaign_getAreaOwner];

private _presenceRange = ([_sector getVariable ["KPLIB_campaign_opforCount", 0]] call KPLIB_fnc_campaign_getActivationRange) + DESPAWN_RANGE_MARGIN;

if (([_position, _presenceRange, KPLIB_side_player] call KPLIB_fnc_core_getUnitsCount) isEqualTo 0) exitWith {};

private _activeMinutes = floor (SECTOR_ELAPSED(_sector) / 60);
private _extraDelay = (((_activeMinutes - DESPAWN_EXTRA_AFTER_MINUTES) * 60) max 0) min (KPLIB_param_maxDespawnDelay * 60);

_sector setVariable ["KPLIB_campaign_despawnTime", time + DESPAWN_DELAY + _extraDelay];
