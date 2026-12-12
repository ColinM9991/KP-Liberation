/*
    File: fn_campaign_initMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the vehicle unlock markers next to the military sectors, colours the sector markers and keeps the attack markers up to date.
        Runs on every machine with an interface once the save is loaded.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _unlockMarkers = ([] call KPLIB_fnc_campaign_getVehicleUnlocks) apply {
    _x params ["_vehicle", "_base"];

    private _marker = createMarkerLocal [format ["vehicleunlockmarker%1", _base], (markerPos _base) vectorAdd [0, UNLOCK_MARKER_OFFSET, 0]];
    _marker setMarkerTextLocal (getText (configFile >> "CfgVehicles" >> _vehicle >> "displayName"));
    _marker setMarkerTypeLocal "mil_pickup";

    [_marker, _base]
};

SVAR(unlockMarkers, _unlockMarkers);

[] call KPLIB_fnc_campaign_updateSectorMarkers;

[{
    private _attacks = PGVAR(attacks, []) apply {[markerPos (_x select 0), _x select 1]};

    [ATTACK_MARKER_PREFIX, _attacks] call KPLIB_fnc_core_updateAttackMarkers;
}, MARKER_UPDATE_INTERVAL] call CBA_fnc_addPerFrameHandler;
