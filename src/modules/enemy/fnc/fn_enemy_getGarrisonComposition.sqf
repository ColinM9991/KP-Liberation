/*
    File: fn_enemy_getGarrisonComposition.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Decides what defends a sector: squads, vehicles and units inside buildings.

    Parameter(s):
        _marker        - Sector marker [STRING, defaults to ""]
        _fortification - Fortification level of the sector [NUMBER, defaults to 0]
        _record - Remaining strength of the garrison from enemy_getGarrisonRecord [ARRAY, defaults to []]

    Returns:
        [squad type, squad count, vehicle classnames, building units, building range] [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]],
    ["_fortification", 0, [0]],
    ["_record", [], [[]]]
];

private _readiness = [] call KPLIB_fnc_enemy_getReadiness;
private _difficulty = KPLIB_param_difficulty;
private _unitCap = KPLIB_param_unitcap;
private _populationFactor = _unitCap min 1;

private _squadType = "army";
private _squadCount = 0;
private _vehicles = [];
private _buildingUnits = 0;
private _buildingRange = 50;

private _addSquadIf = {
    if (_this) then {_squadCount = _squadCount + 1;};
};
private _addMilitiaVehicle = {
    _vehicles pushBack (selectRandom KPLIB_o_militiaVehicles);
};
private _addAdaptiveVehicle = {
    _vehicles pushBack ([] call KPLIB_fnc_enemy_getAdaptiveVehicle);
};
private _rollAbove = {
    (random 100) > _this
};

switch ([_marker] call KPLIB_fnc_campaign_getSectorType) do {
    case "capital": {
        if (_readiness < 30) then {_squadType = "militia";};

        _squadCount = 2;
        (_unitCap >= 1) call _addSquadIf;
        (_unitCap >= 1.5) call _addSquadIf;

        call _addMilitiaVehicle;
        call _addMilitiaVehicle;
        if ((66 / _difficulty) call _rollAbove) then _addMilitiaVehicle;
        if ((50 / _difficulty) call _rollAbove) then _addMilitiaVehicle;
        if (_squadType == "army") then {
            call _addAdaptiveVehicle;
            call _addAdaptiveVehicle;
            if ((33 / _difficulty) call _rollAbove) then _addAdaptiveVehicle;
        };

        _buildingUnits = round (50 * _populationFactor);
        _buildingRange = 200;
    };
    case "city": {
        if (_readiness < 50) then {_squadType = "militia";};

        _squadCount = 1;
        (_unitCap >= 1.25) call _addSquadIf;

        if ((66 / _difficulty) call _rollAbove) then _addMilitiaVehicle;
        if ((33 / _difficulty) call _rollAbove) then _addMilitiaVehicle;
        if (_squadType == "army") then {
            call _addMilitiaVehicle;
            if ((33 / _difficulty) call _rollAbove) then {
                call _addAdaptiveVehicle;
                _squadCount = _squadCount + 1;
            };
        };

        _buildingUnits = round ((18 + round (_readiness / 10)) * _populationFactor);
        _buildingRange = 120;
    };
    case "military": {
        _squadCount = 2;
        (_unitCap >= 1.5) call _addSquadIf;

        call _addAdaptiveVehicle;
        call _addAdaptiveVehicle;
        if ((33 / _difficulty) call _rollAbove) then {
            call _addAdaptiveVehicle;
            _squadCount = _squadCount + 1;
        };
        if ((66 / _difficulty) call _rollAbove) then _addAdaptiveVehicle;

        _buildingUnits = round ((18 + round (_readiness / 4)) * _populationFactor);
        _buildingRange = 120;
    };
    case "factory": {
        if (_readiness < 40) then {_squadType = "militia";};

        _squadCount = 1;
        (_unitCap >= 1.25) call _addSquadIf;

        if (66 call _rollAbove) then _addAdaptiveVehicle;
        if (33 call _rollAbove) then _addMilitiaVehicle;

        _buildingUnits = round ((18 + round (_readiness / 10)) * _populationFactor);
        _buildingRange = 120;
    };
    case "tower": {
        _squadCount = 1;
        (_readiness > 30) call _addSquadIf;
        (_unitCap >= 1.5) call _addSquadIf;

        if (95 call _rollAbove) then _addAdaptiveVehicle;
    };
};

if (_fortification > 0) then {
    _squadCount = _squadCount + ceil (_fortification / 2);
    _buildingUnits = round (_buildingUnits * (1 + FORTIFY_BUILDING_FACTOR * _fortification));

    if (_fortification >= 2) then _addMilitiaVehicle;
    if (_fortification >= FORTIFY_MAX_LEVEL) then _addAdaptiveVehicle;
};

if (_record isNotEqualTo []) then {
    _record params [["_factor", 1, [0]], ["_savedVehicles", [], [[]]], ["_vehiclesKnown", false, [false]]];

    _squadCount = round (_squadCount * _factor);
    _buildingUnits = round (_buildingUnits * _factor);

    if (_vehiclesKnown) then {
        _vehicles = +_savedVehicles;
    };
};

if (_buildingUnits > 0 && {KPLIB_param_adaptive}) then {
    _buildingUnits = round (_buildingUnits * ([] call KPLIB_fnc_enemy_getStrengthFactor));
};

[_squadType, _squadCount, _vehicles select {!isNil "_x"}, _buildingUnits, _buildingRange]
