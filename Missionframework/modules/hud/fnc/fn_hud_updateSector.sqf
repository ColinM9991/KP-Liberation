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

private _sector = player getVariable ["KPLIB_nearSector", ""];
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

private _ratio = [_sector] call KPLIB_fnc_campaign_getPlayerRatio;
private _isPlayerSector = _sector in ([] call KPLIB_fnc_campaign_getPlayerSectors);
private _type = switch (true) do {
    case (_sector in KPLIB_sectors_capital): {"STR_HUD_CAPITAL"};
    case (_sector in KPLIB_sectors_factory): {"STR_HUD_FACTORY"};
    case (_sector in KPLIB_sectors_military): {"STR_HUD_MILITARY"};
    case (_sector in KPLIB_sectors_tower): {"STR_HUD_TOWER"};
    default {"STR_HUD_CITY"};
};
private _state = switch (true) do {
    case (_isPlayerSector): {"STR_HUD_HELD"};
    case (_ratio > 0): {"STR_HUD_CAPTURING"};
    default {"STR_HUD_ENEMY"};
};
private _enemyGroups = {
    side _x isEqualTo KPLIB_side_enemy && {alive leader _x} && {(leader _x) distance2D _position < _radius}
} count allGroups;

private _bar = _overlay displayCtrl IDC_CAPTURE_BAR;
(ctrlPosition _bar) params ["_barX", "_barY", "", "_barHeight"];
_bar ctrlSetPosition [_barX, _barY, CAPTURE_BAR_WIDTH * _ratio, _barHeight];
_bar ctrlCommit CAPTURE_BAR_COMMIT_TIME;

(_overlay displayCtrl IDC_SECTOR_NAME) ctrlSetText (markerText _sector);

private _stateControl = _overlay displayCtrl IDC_SECTOR_STATE;
_stateControl ctrlSetText format ["%1 · %2", localize _type, localize _state];
_stateControl ctrlSetTextColor ([SECTOR_COLOR_ENEMY, SECTOR_COLOR_PLAYER] select _isPlayerSector);

(_overlay displayCtrl IDC_SECTOR_SHARE) ctrlSetText format [localize "STR_HUD_SHARE", round (_ratio * 100), "%", [KPLIB_side_player] call BIS_fnc_sideName];
(_overlay displayCtrl IDC_SECTOR_ENEMIES) ctrlSetText format [localize "STR_HUD_GROUPS", _enemyGroups];
