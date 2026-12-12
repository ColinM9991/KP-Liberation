/*
    File: fn_enemy_getGarrisonComposition.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Decides what defends a sector: squad type and count, vehicles and units inside buildings.
        The garrison grows with the enemy combat readiness, the difficulty and the unit cap setting.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]

    Returns:
        [squad type, squad count, vehicle classnames, building units, building range] [ARRAY]
*/

params [
    ["_marker", "", [""]]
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

switch (true) do {
    case (_marker in KPLIB_sectors_capital): {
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
    case (_marker in KPLIB_sectors_city): {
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
    case (_marker in KPLIB_sectors_military): {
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
    case (_marker in KPLIB_sectors_factory): {
        if (_readiness < 40) then {_squadType = "militia";};

        _squadCount = 1;
        (_unitCap >= 1.25) call _addSquadIf;

        if (66 call _rollAbove) then _addAdaptiveVehicle;
        if (33 call _rollAbove) then _addMilitiaVehicle;

        _buildingUnits = round ((18 + round (_readiness / 10)) * _populationFactor);
        _buildingRange = 120;
    };
    case (_marker in KPLIB_sectors_tower): {
        _squadCount = 1;
        (_readiness > 30) call _addSquadIf;
        (_unitCap >= 1.5) call _addSquadIf;

        if (95 call _rollAbove) then _addAdaptiveVehicle;
    };
};

if (_buildingUnits > 0 && {KPLIB_param_adaptive}) then {
    _buildingUnits = round (_buildingUnits * ([] call KPLIB_fnc_enemy_getStrengthFactor));
};

[_squadType, _squadCount, _vehicles select {!isNil "_x"}, _buildingUnits, _buildingRange]
