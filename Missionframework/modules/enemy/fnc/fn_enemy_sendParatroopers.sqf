/*
    File: fn_enemy_sendParatroopers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Flies paratroopers to a position, in a new helicopter from the nearest air spawn point or in
        the one given. They jump when the helicopter gets close or is hit.

    Parameter(s):
        _target - Sector marker or position to drop at [STRING or ARRAY, defaults to ""]
        _helicopter - Crewed helicopter to use, objNull for a new one [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_target", "", ["", []]],
    ["_helicopter", objNull, [objNull]]
];

if (_target isEqualTo "" || {_target isEqualTo []} || {KPLIB_sectors_airSpawn isEqualTo []}) exitWith {};

private _position = _target;

if (_target isEqualType "") then {
    _position = markerPos _target;
};

private _spawns = KPLIB_sectors_airSpawn apply {[(markerPos _x) distance _position, _x]};
_spawns sort true;

private _origin = markerPos ((_spawns select 0) select 1);

if (isNull _helicopter) then {
    private _classes = KPLIB_o_helicopters select {_x in KPLIB_o_troopTransports};

    if (_classes isEqualTo []) exitWith {};

    _helicopter = createVehicle [selectRandom _classes, _origin, [], 0, "FLY"];
    createVehicleCrew _helicopter;
    (crew _helicopter) joinSilent (createGroup [KPLIB_side_enemy, true]);
};

if (isNull _helicopter) exitWith {};

private _paratroopers = createGroup [KPLIB_side_enemy, true];
private _specs = [];
_specs resize [PARATROOPER_COUNT, [KPLIB_o_paratrooper, _origin]];

[_paratroopers, _specs, {
    params ["_unit", "_arguments"];
    _arguments params ["_helicopter"];

    removeBackpack _unit;
    _unit addBackpack "B_Parachute";
    _unit moveInCargo _helicopter;
}, {
    params ["_paratroopers", "_arguments"];
    _arguments params ["_helicopter", "_position"];

    private _pilots = group (driver _helicopter);

    [_pilots] call KPLIB_fnc_core_resetWaypoints;
    [_paratroopers] call KPLIB_fnc_core_resetWaypoints;

    _helicopter flyInHeight PARATROOPER_FLIGHT_HEIGHT;

    [_pilots, _position, 25, ["MOVE", "MOVE"], ["FULL", "CARELESS", "BLUE", 100]] call KPLIB_fnc_core_addWaypoints;
    [_pilots, _position, 700, ["MOVE", "MOVE", "MOVE"], ["UNCHANGED", "UNCHANGED", "NO CHANGE", 100]] call KPLIB_fnc_core_addWaypoints;
    _pilots setCurrentWaypoint [_pilots, 1];

    [_paratroopers, _position, 100, ["MOVE"], ["NORMAL", "COMBAT", "YELLOW", 50]] call KPLIB_fnc_core_addWaypoints;
    [_paratroopers, _position, 100, ["MOVE"], ["UNCHANGED", "UNCHANGED", "NO CHANGE", 50]] call KPLIB_fnc_core_addWaypoints;

    [{
        params ["_helicopter", "_position"];

        !alive _helicopter
        || {damage _helicopter > PARATROOPER_DROP_DAMAGE}
        || {_helicopter distance _position < PARATROOPER_DROP_DISTANCE}
    }, KPLIB_fnc_enemy_dropParatroopers, [_helicopter, _position, _pilots, _paratroopers]] call CBA_fnc_waitUntilAndExecute;
}, [_helicopter, _position]] call KPLIB_fnc_core_spawnUnits;
