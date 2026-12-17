/*
    File: fn_intel_updateRoadblock.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Per frame handler of roadblock duty. Sends cars and the attack while players man the checkpoint, stops cars there and ends the duty.

    Parameter(s):
        _arguments - Not used [ARRAY]
        _handle - Handle of the per frame handler [NUMBER]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params ["", "_handle"];

private _roadblock = GVAR(roadblock);

if (!([MISSION_ROADBLOCK] call KPLIB_fnc_intel_isTaskRunning) || {_roadblock isEqualTo createHashMap}) exitWith {
    [_handle] call CBA_fnc_removePerFrameHandler;
};

private _checkpoint = _roadblock get "position";
private _cars = _roadblock get "cars";
private _isManned = [_checkpoint, ROADBLOCK_PLAYER_RANGE] call KPLIB_fnc_core_isPlayerNear;

{
    _x params ["_car", "_state", "_since"];

    switch (true) do {
        case (!alive _car || {!alive (driver _car)}): {
            _x set [1, "gone"];
        };
        case (_state isEqualTo "approaching" && {(_car distance2D _checkpoint) < ROADBLOCK_STOP_RANGE}): {
            doStop (driver _car);
            _car setVariable ["KPLIB_intel_roadblockWaiting", true, true];
            _x set [1, "waiting"];
            _x set [2, CBA_missionTime];
        };
        case (_state isEqualTo "waiting" && {(_car getVariable ["KPLIB_intel_cargo", ""]) isEqualTo "bomber"} && {CBA_missionTime - _since > ROADBLOCK_BOMB_DELAY}): {
            triggerAmmo (createVehicle [ROADBLOCK_BOMB_AMMO, getPosATL _car, [], 0, "CAN_COLLIDE"]);
            _car setDamage 1;
            _x set [1, "gone"];
        };
        case (_state isEqualTo "waiting" && {!(_car getVariable ["KPLIB_intel_roadblockWaiting", false])}): {
            _x set [1, "leaving"];
        };
        case (_state isEqualTo "waiting" && {CBA_missionTime - _since > ROADBLOCK_WAIT_TIME}): {
            [_car] call KPLIB_fnc_intel_releaseRoadblockCar;
            _x set [1, "leaving"];
        };
        case (_state isEqualTo "leaving" && {(_car distance2D _checkpoint) > ROADBLOCK_LEAVE_RANGE * 0.9}): {
            deleteVehicleCrew _car;
            deleteVehicle _car;
            _x set [1, "gone"];
        };
    };
} forEach _cars;

_cars = _cars select {(_x select 1) isNotEqualTo "gone"};
_roadblock set ["cars", _cars];

private _isOver = CBA_missionTime > (_roadblock get "endsAt");

if (!_isManned) exitWith {
    if (!_isOver) exitWith {};

    {
        _x params ["_car"];

        deleteVehicleCrew _car;
        deleteVehicle _car;
    } forEach _cars;

    [_handle] call CBA_fnc_removePerFrameHandler;
    SVAR(roadblock, createHashMap);

    [MISSION_ROADBLOCK] call KPLIB_fnc_intel_finishMission;
    ["KPLIB_intel_event_warningIssued", ["STR_SECONDARY_ROADBLOCK_ABANDONED", []]] call CBA_fnc_globalEvent;
};

if ((_roadblock get "attackAt") > 0 && {CBA_missionTime > (_roadblock get "attackAt")}) then {
    _roadblock set ["attackAt", -1];
    [_roadblock] call KPLIB_fnc_intel_attackRoadblock;
};

if (!_isOver && {CBA_missionTime > (_roadblock get "nextCarAt")} && {count _cars < ROADBLOCK_MAX_CARS}) then {
    _roadblock set ["nextCarAt", CBA_missionTime + ROADBLOCK_CAR_INTERVAL + random ROADBLOCK_CAR_RANDOM];
    [_roadblock] call KPLIB_fnc_intel_spawnRoadblockCar;
};

if (!_isOver || {(_cars findIf {(_x select 1) isEqualTo "waiting"}) > -1}) exitWith {};

[_handle] call CBA_fnc_removePerFrameHandler;
SVAR(roadblock, createHashMap);

[MISSION_ROADBLOCK, "", [["intel", ROADBLOCK_INTEL], ["reputation", ROADBLOCK_REPUTATION]]] call KPLIB_fnc_intel_finishMission;
["KPLIB_intel_event_warningIssued", ["STR_SECONDARY_ROADBLOCK_DONE", [ROADBLOCK_INTEL]]] call CBA_fnc_globalEvent;
