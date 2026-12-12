/*
    File: fn_enemy_updateSightings.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks the map grids in which enemy groups move near a player held radio tower or a FOB with an observation post.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

{
    deleteMarkerLocal _x;
} forEach GVAR(sightingMarkers);

private _offset = [SIGHTING_OFFSETS, SIGHTING_OFFSET_WORLDS find (toLowerANSI worldName), 0] call KPLIB_fnc_core_selectOrDefault;
private _halfGrid = SIGHTING_GRID / 2;
private _markers = [];
private _posts = ([] call KPLIB_fnc_fob_getFobs) select {["observation", _x] call KPLIB_fnc_fob_hasUpgrade};

private _groups = allGroups select {
    side _x isEqualTo KPLIB_side_enemy
    && {((units _x) findIf {!captive _x}) isNotEqualTo -1}
};
private _sightings = (_groups apply {[getPosATL (leader _x), side _x]}) + (PGVAR(virtualPatrols, []) apply {[_x, KPLIB_side_enemy]});

{
    _x params ["_position", "_side"];
    _position params ["_posX", "_posY"];

    private _gridX = (floor _posX) - ((floor _posX) mod SIGHTING_GRID);
    private _gridY = (floor _posY) - ((floor _posY) mod SIGHTING_GRID);

    if (_offset > 0) then {
        _gridY = _gridY - _offset;

        if (_gridY + SIGHTING_GRID < _posY) then {
            _gridY = _gridY + SIGHTING_GRID;
        };
    };

    private _marker = format ["kp_marker_grid_%1_%2", _gridX, _gridY];

    if (_marker in _markers) then {
        _marker setMarkerAlphaLocal ((markerAlpha _marker) + SIGHTING_ALPHA_STEP);
    } else {
        createMarkerLocal [_marker, [_gridX + _halfGrid, _gridY + _halfGrid, 0]];
        _marker setMarkerShapeLocal "RECTANGLE";
        _marker setMarkerSizeLocal [_halfGrid, _halfGrid];
        _marker setMarkerColorLocal format ["Color%1", _side];
        _marker setMarkerAlphaLocal SIGHTING_ALPHA_START;
        _markers pushBack _marker;
    };
} forEach (_sightings select {
    private _position = _x select 0;

    ([_position, KPLIB_side_player, KPLIB_range_radioTowerScan] call KPLIB_fnc_campaign_getNearestTower) isNotEqualTo ""
    || {(_posts findIf {(_x distance2D _position) < OBSERVATION_RANGE}) > -1}
});

SVAR(sightingMarkers, _markers);

[KPLIB_fnc_enemy_updateSightings, [], SIGHTING_INTERVAL_MIN + random SIGHTING_INTERVAL_RANDOM] call CBA_fnc_waitAndExecute;
