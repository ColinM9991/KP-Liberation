/*
    File: fn_intel_updateConvoyHijack.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Per frame handler of the convoy hijack mission, run every few seconds. Moves the convoy
        marker, lets the escort react once the convoy is attacked and ends the mission when the
        ammo truck or its driver is lost.

    Parameter(s):
        _arguments - Vehicles, convoy group, troop group, markers and whether the convoy was attacked [ARRAY]
        _handle - Handle of the per frame handler [NUMBER]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params ["_arguments", "_handle"];
_arguments params ["_vehicles", "_convoy", "_troops", "_markers", "_attacked"];
_vehicles params ["", "", "_transport", "_troopTruck"];

(_markers select 0) setMarkerPos (getPos _transport);

if (!_attacked && {(_vehicles findIf {!alive _x || {damage _x > CONVOY_DAMAGE_ALERT} || {!alive (driver _x)}}) > -1}) then {
    _arguments set [4, true];

    private _driver = driver _troopTruck;

    if (alive _driver) then {
        private _driverGroup = createGroup [KPLIB_side_enemy, true];

        [_driver] joinSilent _driverGroup;
        [_driverGroup] call KPLIB_fnc_core_resetWaypoints;
        [_driverGroup, getPos _troopTruck, 0] call KPLIB_fnc_core_addWaypoints;
    };

    _troops leaveVehicle _troopTruck;

    {
        unassignVehicle _x;
        moveOut _x;
    } forEach (units _troops);

    _troops setBehaviour "COMBAT";
    _troops setCombatMode "RED";

    _convoy setBehaviour "COMBAT";
    _convoy setSpeedMode "FULL";
};

if (alive _transport && {alive (driver _transport)}) exitWith {};

[_handle] call CBA_fnc_removePerFrameHandler;

[{
    {
        deleteMarker _x;
    } forEach _this;

    [CONVOY_READINESS_FACTOR] call KPLIB_fnc_enemy_scaleReadiness;
    ["lib_secondary_convoy_destroyed"] call KPLIB_fnc_intel_finishMission;
}, _markers, CONVOY_END_DELAY] call CBA_fnc_waitAndExecute;
