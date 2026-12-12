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
private _sectorType = [_sector] call KPLIB_fnc_campaign_getSectorType;
private _radius = KPLIB_range_sectorCapture * ([1, CAPITAL_CAPTURE_RADIUS_FACTOR] select (_sectorType isEqualTo "capital"));
([_position, _radius, [KPLIB_side_player, KPLIB_side_enemy]] call KPLIB_fnc_core_countUnitsBySide) params ["_players", "_enemies"];

private _color = switch ([_players, _enemies] call KPLIB_fnc_campaign_getOwnerByCounts) do {
    case KPLIB_side_player: {KPLIB_color_player};
    case KPLIB_side_enemy: {KPLIB_color_enemy};
    case KPLIB_side_resistance: {"ColorCivilian"};
    default {"ColorGrey"};
};

CAPTURE_MARKER setMarkerPosLocal _position;
CAPTURE_MARKER setMarkerColorLocal _color;
CAPTURE_MARKER setMarkerSizeLocal [_radius, _radius];

private _ratio = [[0, 1] select ([_sector] call KPLIB_fnc_campaign_isPlayerSector), _players / ((_players + _enemies) max 1)] select (_players + _enemies > 0);
private _subtitle = switch (_sectorType) do {
    case "capital": {localize "STR_HUD_CAPITAL"};
    case "city": {localize "STR_HUD_CITY"};
    default {""};
};
private _enemyGroups = {
    side _x isEqualTo KPLIB_side_enemy && {alive leader _x} && {(leader _x) distance2D _position < _radius}
} count allGroups;

private _bar = _overlay displayCtrl IDC_CAPTURE_BAR;
(ctrlPosition _bar) params ["_barX", "_barY", "", "_barHeight"];
_bar ctrlSetPosition [_barX, _barY, CAPTURE_BAR_WIDTH * _ratio, _barHeight];
_bar ctrlCommit CAPTURE_BAR_COMMIT_TIME;

(_overlay displayCtrl IDC_SECTOR_NAME) ctrlSetText (markerText _sector);

private _hasSubtitle = _subtitle isNotEqualTo "";
(_overlay displayCtrl IDC_SECTOR_STATE) ctrlSetText _subtitle;

if (_hasSubtitle isNotEqualTo (_overlay getVariable ["KPLIB_hud_sectorSubtitle", true])) then {
    _overlay setVariable ["KPLIB_hud_sectorSubtitle", _hasSubtitle];

    private _top = _barY - SECTOR_GRID_H * ([7, 11] select _hasSubtitle);
    private _background = _overlay displayCtrl IDC_SECTOR_BACKGROUND;
    _background ctrlSetPositionY _top;
    _background ctrlSetPositionH (SECTOR_GRID_H * ([17, 21] select _hasSubtitle));
    _background ctrlCommit 0;

    private _name = _overlay displayCtrl IDC_SECTOR_NAME;
    _name ctrlSetPositionY (_top + SECTOR_GRID_H);
    _name ctrlCommit 0;
};

(_overlay displayCtrl IDC_SECTOR_SHARE) ctrlSetText format [localize "STR_HUD_SHARE", round (_ratio * 100), "%", [KPLIB_side_player] call BIS_fnc_sideName];
(_overlay displayCtrl IDC_SECTOR_ENEMIES) ctrlSetText format [localize "STR_HUD_GROUPS", _enemyGroups];
