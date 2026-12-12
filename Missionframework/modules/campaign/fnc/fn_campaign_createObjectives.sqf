/*
    File: fn_campaign_createObjectives.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Places the objectives the players have to secure to take an activated sector and marks their rough location.

    Parameter(s):
        _sector - Sector [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", locationNull, [locationNull]]
];


_sector setVariable ["KPLIB_campaign_objectives", []];
_sector setVariable ["KPLIB_campaign_objectivesHinted", false];

private _classIndex = OBJECTIVE_CLASSES findIf {isClass (configFile >> "CfgVehicles" >> _x)};

if (!KPLIB_param_sectorObjectives || {_classIndex isEqualTo -1}) exitWith {};

private _class = OBJECTIVE_CLASSES select _classIndex;
private _marker = SECTOR_MARKER(_sector);
private _position = SECTOR_POSITION(_sector);
private _radius = KPLIB_range_sectorCapture * OBJECTIVE_RADIUS_FACTOR;
private _countIndex = OBJECTIVE_COUNTS findIf {_marker in (_x select 0)};
private _count = 1;

if (_countIndex > -1) then {
    _count = (OBJECTIVE_COUNTS select _countIndex) select 1;
};

private _spots = [];

{
    private _buildingSpots = _x buildingPos -1;

    if (_buildingSpots isNotEqualTo []) then {
        _spots pushBack (selectRandom _buildingSpots);
    };
} forEach ((nearestObjects [_position, ["House"], _radius]) select {alive _x});

private _objects = [];

for "_index" from 1 to _count do {
    private _spot = [];

    if (_spots isEqualTo []) then {
        _spot = (_position getPos [random _radius, random 360]) findEmptyPosition [0, OBJECTIVE_SEARCH_RADIUS, _class];
    } else {
        _spot = _spots deleteAt (floor (random (count _spots)));
    };

    if (_spot isEqualTo []) then {
        _spot = +_position;
    };

    private _object = createVehicle [_class, _spot, [], 0, "CAN_COLLIDE"];
    private _area = createMarker [format ["%1%2_%3", OBJECTIVE_MARKER_PREFIX, _marker, _index], _spot getPos [random OBJECTIVE_MARKER_OFFSET, random 360]];

    _object setDir (random 360);
    _object setPosATL _spot;
    _object setVariable ["KPLIB_campaign_objective", true, true];
    _object setVariable ["KPLIB_campaign_objectiveData", [_marker, _area]];

    _area setMarkerShapeLocal "ELLIPSE";
    _area setMarkerSizeLocal [OBJECTIVE_MARKER_RADIUS, OBJECTIVE_MARKER_RADIUS];
    _area setMarkerBrushLocal "FDiagonal";
    _area setMarkerAlphaLocal OBJECTIVE_MARKER_ALPHA;
    _area setMarkerColor KPLIB_color_enemyActive;

    _objects pushBack _object;
};

_sector setVariable ["KPLIB_campaign_objectives", _objects];

["KPLIB_campaign_event_objectivesCreated", [_marker, _count]] call CBA_fnc_globalEvent;
