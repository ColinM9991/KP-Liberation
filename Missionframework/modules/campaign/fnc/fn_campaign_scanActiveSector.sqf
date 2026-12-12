/*
    File: fn_campaign_scanActiveSector.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Updates who controls an active sector and delays its despawn while players are around.

    Parameter(s):
        _sector - Sector namespace [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", locationNull, [locationNull]]
];

private _marker = SECTOR_MARKER(_sector);
private _position = SECTOR_POSITION(_sector);
private _captureRadius = [KPLIB_range_sectorCapture, KPLIB_range_sectorCapture * CAPITAL_CAPTURE_RADIUS_FACTOR] select ((KPLIB_sectors_types getOrDefault [_marker, ""]) isEqualTo "capital");

_sector setVariable ["KPLIB_campaign_owner", [_position, _captureRadius] call KPLIB_fnc_campaign_getAreaOwner];

[_sector] call KPLIB_fnc_campaign_updateObjectives;

if (
    SECTOR_OWNER(_sector) isEqualTo KPLIB_side_player
    && {!(_sector getVariable ["KPLIB_campaign_objectivesHinted", true])}
) then {
    private _remaining = [_sector] call KPLIB_fnc_campaign_countObjectives;

    _sector setVariable ["KPLIB_campaign_objectivesHinted", true];

    if (_remaining > 0) then {
        ["KPLIB_campaign_event_objectivesPending", [_marker, _remaining]] call CBA_fnc_globalEvent;
    };
};

private _presenceRange = ([_sector getVariable ["KPLIB_campaign_opforCount", 0]] call KPLIB_fnc_campaign_getActivationRange) + DESPAWN_RANGE_MARGIN;

if (([_position, _presenceRange, KPLIB_side_player] call KPLIB_fnc_core_getUnitsCount) isEqualTo 0) exitWith {};

private _activeMinutes = floor (SECTOR_ELAPSED(_sector) / 60);
private _extraDelay = (((_activeMinutes - DESPAWN_EXTRA_AFTER_MINUTES) * 60) max 0) min (KPLIB_param_maxDespawnDelay * 60);

_sector setVariable ["KPLIB_campaign_despawnTime", time + DESPAWN_DELAY + _extraDelay];
