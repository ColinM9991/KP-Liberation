/*
    File: fn_fob_create.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Registers a new FOB, announces it and schedules a save.
        The FOB building is placed next to the given position when it does not exist yet, as for the prebuilt first FOB.

    Parameter(s):
        _position - Position of the FOB [ARRAY, defaults to [0, 0, 0]]
        _createBuilding - True to also create the FOB building [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_createBuilding", false, [false]]
];

private _fobs = PGVAR(fobs, []) + [_position];

PSVAR(fobs, _fobs);
[_position] call KPLIB_fnc_fob_addSite;

if (_createBuilding) then {
    private _buildingPosition = _position vectorAdd BUILDING_OFFSET;
    _buildingPosition set [2, 0];

    [_buildingPosition, BUILDING_CLEARANCE_RADIUS] call KPLIB_fnc_fob_addClearance;

    private _building = KPLIB_b_fobBuilding createVehicle _buildingPosition;
    _building setPos _buildingPosition;
    _building setVectorUp [0, 0, 1];
    [_building] call KPLIB_fnc_core_addObjectInit;
};

["stats_fobs_built"] call KPLIB_fnc_campaign_addStat;

["KPLIB_fob_event_built", [_position, [_position] call KPLIB_fnc_fob_getName]] call CBA_fnc_globalEvent;

[KPLIB_fnc_persistence_save, [], SAVE_DELAY] call CBA_fnc_waitAndExecute;
