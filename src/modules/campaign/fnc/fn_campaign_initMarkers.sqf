/*
    File: fn_campaign_initMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the vehicle unlock markers, colours the sector markers and shows the attack markers, updating them when the server reports a change.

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

[PGVAR(attacks, [])] call KPLIB_fnc_campaign_showAttackMarkers;

["KPLIB_campaign_event_attacksChanged", KPLIB_fnc_campaign_showAttackMarkers] call CBA_fnc_addEventHandler;
