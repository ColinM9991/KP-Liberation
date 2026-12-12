/*
    File: fn_hud_start.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_core_event_playerReady handler. Creates the local marker of the capture zone and starts
        the overlay updates.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _marker = createMarkerLocal [CAPTURE_MARKER, markers_reset];
_marker setMarkerColorLocal "ColorUNKNOWN";
_marker setMarkerShapeLocal "ELLIPSE";
_marker setMarkerBrushLocal "SolidBorder";
_marker setMarkerSizeLocal [KPLIB_range_sectorCapture, KPLIB_range_sectorCapture];

[KPLIB_fnc_hud_update, UPDATE_INTERVAL] call CBA_fnc_addPerFrameHandler;
