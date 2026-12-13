/*
    File: fn_fob_create.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Registers a new FOB and announces it.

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
["KPLIB_fob_event_fobsChanged", [_fobs]] call CBA_fnc_globalEvent;
[_position] call KPLIB_fnc_fob_addSite;

if (_createBuilding) then {
    private _buildingPosition = _position vectorAdd BUILDING_OFFSET;
    _buildingPosition set [2, 0];

    [_buildingPosition, BUILDING_CLEARANCE_RADIUS] call KPLIB_fnc_fob_addClearance;

    private _building = createVehicle [KPLIB_b_fobBuilding, _buildingPosition, [], 0, "CAN_COLLIDE"];
    _building setPos _buildingPosition;
    _building setVectorUp [0, 0, 1];
    [_building] call KPLIB_fnc_fob_trackObject;
};

["stats_fobs_built"] call KPLIB_fnc_campaign_addStat;
["STR_JOURNAL_FOB_BUILT", [[_position] call KPLIB_fnc_fob_getName]] call KPLIB_fnc_campaign_addJournalEntry;

["KPLIB_fob_event_built", [_position, [_position] call KPLIB_fnc_fob_getName]] call CBA_fnc_globalEvent;

[KPLIB_fnc_persistence_save, [], SAVE_DELAY] call CBA_fnc_waitAndExecute;
