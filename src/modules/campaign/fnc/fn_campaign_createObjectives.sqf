/*
    File: fn_campaign_createObjectives.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Places the objectives the players have to deal with to take an activated sector and marks their rough location.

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

if (!KPLIB_param_sectorObjectives) exitWith {};

private _marker = SECTOR_MARKER(_sector);
private _position = SECTOR_POSITION(_sector);
private _type = KPLIB_sectors_types getOrDefault [_marker, ""];
private _radius = KPLIB_range_sectorCapture * OBJECTIVE_RADIUS_FACTOR;
private _count = (createHashMapFromArray OBJECTIVE_COUNTS) getOrDefault [_type, 1];
private _kinds = [];
private _weights = [];

{
    private _types = _y getOrDefault ["sectorTypes", []];

    if (_types isEqualTo [] || {_type in _types}) then {
        _kinds pushBack _x;
        _weights pushBack (_y getOrDefault ["weight", OBJECTIVE_DEFAULT_WEIGHT]);
    };
} forEach GVAR(objectiveKinds);

if (_kinds isEqualTo []) exitWith {};

private _spots = [];

{
    private _buildingSpots = _x buildingPos -1;

    if (_buildingSpots isNotEqualTo []) then {
        _spots pushBack (selectRandom _buildingSpots);
    };
} forEach ((_position nearObjects ["House", _radius]) select {alive _x});

private _objects = [];

for "_index" from 1 to _count do {
    private _kind = _kinds selectRandomWeighted _weights;
    private _definition = GVAR(objectiveKinds) get _kind;
    private _spot = [];

    if (_spots isEqualTo [] || {_definition getOrDefault ["outdoors", false]}) then {
        _spot = (_position getPos [random _radius, random 360]) findEmptyPosition [0, OBJECTIVE_SEARCH_RADIUS, "Land_Cargo_Patrol_V1_F"];
    } else {
        _spot = _spots deleteAt (floor (random (count _spots)));
    };

    if (_spot isEqualTo []) then {
        _spot = +_position;
    };

    private _object = [_marker, _spot] call (_definition get "create");

    if (!isNull _object) then {
        private _area = createMarker [format ["%1%2_%3", OBJECTIVE_MARKER_PREFIX, _marker, _index], _spot getPos [random OBJECTIVE_MARKER_OFFSET, random 360]];

        _object setVariable ["KPLIB_campaign_objective", _definition getOrDefault ["canHold", false], true];
        _object setVariable ["KPLIB_campaign_objectiveKind", _kind];
        _object setVariable ["KPLIB_campaign_objectiveData", [_marker, _area]];

        _area setMarkerShapeLocal "ELLIPSE";
        _area setMarkerSizeLocal [OBJECTIVE_MARKER_RADIUS, OBJECTIVE_MARKER_RADIUS];
        _area setMarkerBrushLocal "FDiagonal";
        _area setMarkerAlphaLocal OBJECTIVE_MARKER_ALPHA;
        _area setMarkerColor KPLIB_color_enemyActive;

        private _task = format ["%1%2_%3", OBJECTIVE_TASK_PREFIX, _marker, _index];

        [
            true,
            _task,
            [_definition get "description", _definition get "title", ""],
            markerPos _area,
            "CREATED",
            -1,
            false,
            _definition getOrDefault ["taskType", "search"],
            false
        ] call BIS_fnc_taskCreate;

        _object setVariable ["KPLIB_campaign_objectiveTask", _task];
        _objects pushBack _object;
    };
};

_sector setVariable ["KPLIB_campaign_objectives", _objects];

if (_objects isNotEqualTo []) then {
    ["KPLIB_campaign_event_objectivesCreated", [_marker, count _objects]] call CBA_fnc_globalEvent;
};
