/*
    File: fn_intel_startRescue.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the search and rescue mission: a crashed helicopter whose two pilots are held by an
        enemy patrol. Every pilot brought back to a FOB alive pays intel.

    Parameter(s):
        _spawn - Spawn point marker the helicopter crashed near [STRING, defaults to ""]

    Returns:
        Mission was set up [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_spawn", "", [""]]
];

private _crashSite = (markerPos _spawn) getPos [random 200, random 360];

[_spawn, _crashSite] call KPLIB_fnc_enemy_reserveSpawnPoint;

private _wreck = createVehicle [KPLIB_sarWreck, _crashSite, [], 0, "CAN_COLLIDE"];
_wreck allowDamage false;
_wreck setPos _crashSite;
_wreck setDir (random 360);

(createVehicle [KPLIB_sarFire, _crashSite, [], 0, "CAN_COLLIDE"]) setPos _crashSite;

private _pilotGroup = createGroup [KPLIB_side_enemy, true];
private _pilotPosition = _crashSite getPos [25, random 360];
private _pilotUnits = [];

for "_pilot" from 1 to 2 do {
    _pilotUnits pushBack [KPLIB_b_heliPilotUnit, _pilotPosition getPos [1, random 360], "PRIVATE", 0.5];
};

[_pilotGroup, _pilotUnits, {
    params ["_unit"];

    _unit setDir (random 360);
    [_unit] call KPLIB_fnc_enemy_surrenderUnit;
}, {
    params ["_pilotGroup"];

    [KPLIB_fnc_intel_updateRescue, RESCUE_INTERVAL, [units _pilotGroup]] call CBA_fnc_addPerFrameHandler;
}] call KPLIB_fnc_core_spawnUnits;

private _corners = [[-1, -1], [1, -1], [1, 1], [-1, 1]] apply {
    _crashSite vectorAdd [(_x select 0) * RESCUE_PATROL_SIZE, (_x select 1) * RESCUE_PATROL_SIZE, 0]
};
private _patrol = createGroup [KPLIB_side_enemy, true];

[_patrol, ([] call KPLIB_fnc_enemy_getSquadComposition) apply {[_x, _corners select 0, "PRIVATE", 0.5]}, {}, {
    params ["_patrol", "_corners"];

    [_patrol] call KPLIB_fnc_core_resetWaypoints;

    {
        [_patrol, _x, 0, ["MOVE"], ["LIMITED", "SAFE", "NO CHANGE", 5]] call KPLIB_fnc_core_addWaypoints;
    } forEach _corners;

    [_patrol, _corners select 0, 0, ["CYCLE"]] call KPLIB_fnc_core_addWaypoints;
    [_patrol] call KPLIB_fnc_core_offloadGroup;
}, _corners] call KPLIB_fnc_core_spawnUnits;

private _sentries = createGroup [KPLIB_side_enemy, true];
private _sentryUnits = [];

for "_sentry" from 1 to (2 + floor (random 3)) do {
    _sentryUnits pushBack [KPLIB_o_sentry, _pilotPosition getPos [1, random 360], "PRIVATE", 0.5];
};

[_sentries, _sentryUnits, {}, {
    params ["_sentries"];

    (leader _sentries) setDir (random 360);
    [_sentries] call KPLIB_fnc_core_offloadGroup;
}] call KPLIB_fnc_core_spawnUnits;

(createVehicle [KPLIB_o_transportTruck, _crashSite getPos [25, random 360], [], 0, "NONE"]) setDir (random 360);

private _pool = [KPLIB_o_armyVehicles, KPLIB_o_armyVehiclesLight] select (([] call KPLIB_fnc_enemy_getReadiness) < RESCUE_LIGHT_VEHICLE_READINESS);

{
    if ((random 100) < _x) then {
        [_crashSite getPos [30 + random 30, random 360], selectRandom _pool, true, true, {
            params ["_group"];

            [_group] call KPLIB_fnc_core_offloadGroup;
        }] call KPLIB_fnc_enemy_spawnVehicle;
    };
} forEach RESCUE_VEHICLE_CHANCES;

[MISSION_RESCUE, _crashSite, "lib_intel_sar"] call KPLIB_fnc_intel_markMission;

true
