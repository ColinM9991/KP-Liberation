/*
    File: fn_enemy_reportGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Works out how much of a garrison is left when its sector deactivates and reports it to the server.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]
        _units - Units and vehicles of the garrison [ARRAY, defaults to []]
        _queue - Spawn steps that did not run yet [ARRAY, defaults to []]
        _plan - [planned infantry, planned vehicles] [ARRAY, defaults to [0, 0]]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]],
    ["_units", [], [[]]],
    ["_queue", [], [[]]],
    ["_plan", [0, 0], [[]]]
];

_plan params [["_plannedInfantry", 0, [0]], ["_plannedVehicles", 0, [0]]];

private _vehicles = _units select {!isNull _x && {!(_x isKindOf "Man")}};
private _crew = [];

{
    _crew append (units (_x getVariable ["KPLIB_enemy_crewGroup", grpNull]));
} forEach _vehicles;

private _infantry = {
    alive _x
    && {_x isKindOf "Man"}
    && {!captive _x}
    && {!(_x in _crew)}
    && {(side group _x) isEqualTo KPLIB_side_enemy}
} count _units;

_infantry = _infantry + ({(_x select 0) in GARRISON_INFANTRY_STEPS} count _queue);

private _remainingVehicles = (_vehicles select {
    alive _x && {canMove _x} && {!(_x getVariable ["KPLIB_captured", false])}
}) apply {typeOf _x};

{
    if ((_x select 0) isEqualTo KPLIB_fnc_enemy_spawnGarrisonVehicle) then {
        _remainingVehicles pushBack ((_x select 1) select 1);
    };
} forEach _queue;

private _survival = [1, (_infantry / _plannedInfantry) min 1] select (_plannedInfantry > 0);
private _vehiclesLost = (count _remainingVehicles) < _plannedVehicles;

["KPLIB_enemy_event_garrisonReported", [_marker, _survival, _remainingVehicles, _vehiclesLost]] call CBA_fnc_serverEvent;
