/*
    File: fn_civilian_planIedSites.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Plants IED sites next to the roads around a position.

    Parameter(s):
        _center - Position to plant around [ARRAY, defaults to [0, 0, 0]]
        _count - Number of sites [NUMBER, defaults to 0]
        _radius - Distance from the center [NUMBER, defaults to 100]
        _side - Side that plants them, sideUnknown to decide by the reputation [SIDE, defaults to sideUnknown]
        _expiresAt - Mission time they are given up at, -1 to keep them [NUMBER, defaults to -1]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_center", [0, 0, 0], [[]], [2, 3]],
    ["_count", 0, [0]],
    ["_radius", 100, [0]],
    ["_side", sideUnknown, [sideUnknown]],
    ["_expiresAt", -1, [0]]
];

if (_side isEqualTo sideUnknown) then {
    _side = [] call KPLIB_fnc_civilian_getIedSide;
};

private _triggers = IED_TRIGGERS apply {_x select 0};
private _triggerWeights = IED_TRIGGERS apply {_x select 1};
private _variants = IED_VARIANTS apply {_x select 0};
private _variantWeights = IED_VARIANTS apply {_x select 1};

for "_index" from 1 to (round (_count * KPLIB_param_iedDensity)) do {
    private _roads = (_center getPos [random _radius, random 360]) nearRoads IED_ROAD_SEARCH;

    if (_roads isNotEqualTo []) then {
        private _road = selectRandom _roads;
        private _position = (getPosATL _road) getPos [IED_ROAD_OFFSET_MIN + random (IED_ROAD_OFFSET_MAX - IED_ROAD_OFFSET_MIN), random 360];
        private _variant = _variants selectRandomWeighted _variantWeights;

        if (_variant isEqualTo "vbied" && {KPLIB_c_vehicles isEqualTo []}) then {
            _variant = "single";
        };

        private _trigger = ["command", _triggers selectRandomWeighted _triggerWeights] select (_variant isNotEqualTo "vbied");

        [_position, _trigger, _variant, _side, _expiresAt] call KPLIB_fnc_civilian_addIedSite;
    };
};
