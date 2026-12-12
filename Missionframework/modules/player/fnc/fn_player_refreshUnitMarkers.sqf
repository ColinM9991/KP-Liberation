/*
    File: fn_player_refreshUnitMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Brings the unit map markers in line with the players of the own side and the AI of the own group:
        one marker per unit on foot and one per vehicle they crew. Markers of everything else are removed.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _side = side group player;
private _players = playableUnits select {side group _x == _side};

if (_players isEqualTo []) then {
    _players = [player];
};

private _units = (_players + ((units group player) select {!isPlayer _x})) select {alive _x};
private _onFoot = _units select {isNull objectParent _x};
private _vehicles = (_units - _onFoot) apply {objectParent _x};
private _wanted = _onFoot + (_vehicles arrayIntersect _vehicles);
private _markers = [];

{
    _x params ["_object", "_marker"];

    if (_object in _wanted) then {
        _markers pushBack _x;
    } else {
        deleteMarkerLocal _marker;
    };
} forEach GVAR(unitMarkers);

private _count = GVAR(unitMarkerCount);

{
    _count = _count + 1;

    private _marker = createMarkerLocal [format ["%1%2", UNIT_MARKER_PREFIX, _count], getPosASL _x];

    _marker setMarkerColorLocal KPLIB_color_player;
    _markers pushBack [_x, _marker];
} forEach (_wanted - (_markers apply {_x select 0}));

{
    _x call KPLIB_fnc_player_styleUnitMarker;
} forEach _markers;

SVAR(unitMarkerCount, _count);
SVAR(unitMarkers, _markers);
