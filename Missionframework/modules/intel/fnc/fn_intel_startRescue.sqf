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
private _pilots = [];

for "_pilot" from 1 to 2 do {
    private _unit = [KPLIB_b_heliPilotUnit, _pilotPosition getPos [1, random 360], _pilotGroup, "PRIVATE", 0.5] call KPLIB_fnc_core_createManagedUnit;

    _unit setDir (random 360);
    [_unit] call KPLIB_fnc_enemy_surrenderUnit;

    _pilots pushBack _unit;
};

private _corners = [[-1, -1], [1, -1], [1, 1], [-1, 1]] apply {
    _crashSite vectorAdd [(_x select 0) * RESCUE_PATROL_SIZE, (_x select 1) * RESCUE_PATROL_SIZE, 0]
};
private _patrol = createGroup [KPLIB_side_enemy, true];

{
    [_x, _corners select 0, _patrol, "PRIVATE", 0.5] call KPLIB_fnc_core_createManagedUnit;
} forEach ([] call KPLIB_fnc_enemy_getSquadComposition);

[_patrol] call KPLIB_fnc_core_resetWaypoints;

{
    [_patrol, _x, 0, ["MOVE"], ["LIMITED", "SAFE", "NO CHANGE", 5]] call KPLIB_fnc_core_addWaypoints;
} forEach _corners;

[_patrol, _corners select 0, 0, ["CYCLE"]] call KPLIB_fnc_core_addWaypoints;

private _sentries = createGroup [KPLIB_side_enemy, true];

for "_sentry" from 1 to (2 + floor (random 3)) do {
    [KPLIB_o_sentry, _pilotPosition getPos [1, random 360], _sentries, "PRIVATE", 0.5] call KPLIB_fnc_core_createManagedUnit;
};

(leader _sentries) setDir (random 360);

(createVehicle [KPLIB_o_transportTruck, _crashSite getPos [25, random 360], [], 0, "NONE"]) setDir (random 360);

private _pool = [KPLIB_o_armyVehicles, KPLIB_o_armyVehiclesLight] select (([] call KPLIB_fnc_enemy_getReadiness) < RESCUE_LIGHT_VEHICLE_READINESS);

{
    if ((random 100) < _x) then {
        [_crashSite getPos [30 + random 30, random 360], selectRandom _pool, true] call KPLIB_fnc_enemy_spawnVehicle;
    };
} forEach RESCUE_VEHICLE_CHANCES;

[_crashSite, "lib_intel_sar"] call KPLIB_fnc_intel_markMission;

[KPLIB_fnc_intel_updateRescue, RESCUE_INTERVAL, [_pilots]] call CBA_fnc_addPerFrameHandler;

true
