/*
    File: fn_hud_updateSector.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the name and the capture bar of the nearest sector in activation range and draws its
        capture zone on the map, coloured by the side that holds the zone.

    Parameter(s):
        _overlay - Overlay display [DISPLAY, defaults to displayNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_overlay", displayNull, [displayNull]]
];

private _sector = [KPLIB_range_sectorActivation] call KPLIB_fnc_campaign_getNearestSector;
private _hasSector = _sector isNotEqualTo "";

{
    (_overlay displayCtrl _x) ctrlShow _hasSector;
} forEach IDCS_SECTOR;

if (!_hasSector) exitWith {
    CAPTURE_MARKER setMarkerPosLocal markers_reset;
};

private _position = markerPos _sector;
private _radius = KPLIB_range_sectorCapture * ([1, CAPITAL_CAPTURE_RADIUS_FACTOR] select (_sector in KPLIB_sectors_capital));
private _color = switch ([_position, _radius] call KPLIB_fnc_campaign_getAreaOwner) do {
    case KPLIB_side_player: {KPLIB_color_player};
    case KPLIB_side_enemy: {KPLIB_color_enemy};
    case KPLIB_side_resistance: {"ColorCivilian"};
    default {"ColorGrey"};
};

CAPTURE_MARKER setMarkerPosLocal _position;
CAPTURE_MARKER setMarkerColorLocal _color;
CAPTURE_MARKER setMarkerSizeLocal [_radius, _radius];

private _bar = _overlay displayCtrl IDC_CAPTURE_BAR;
(ctrlPosition _bar) params ["_barX", "_barY", "", "_barHeight"];
_bar ctrlSetPosition [_barX, _barY, CAPTURE_BAR_WIDTH * safeZoneW * ([_sector] call KPLIB_fnc_campaign_getPlayerRatio), _barHeight];
_bar ctrlCommit CAPTURE_BAR_COMMIT_TIME;

private _name = _overlay displayCtrl IDC_SECTOR_NAME;
_name ctrlSetText (markerText _sector);
_name ctrlSetTextColor ([SECTOR_COLOR_ENEMY, SECTOR_COLOR_PLAYER] select (_sector in ([] call KPLIB_fnc_campaign_getPlayerSectors)));
