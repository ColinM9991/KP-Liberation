/*
    File: fn_fob_spawnBox.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns the FOB box or truck at the start base and replaces it when it is lost.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (PGVAR(fobs, []) isNotEqualTo []) exitWith {};

if !(KPLIB_fobLogic getVariable ["startBoxWatched", false]) then {
    SVAR(startBoxWatched, true);

    ["EntityKilled", {
        params ["_object"];

        [_object] call KPLIB_fnc_fob_handleStartBoxRemoved;
    }] call KPLIB_fnc_core_addMissionEventHandler;
    ["EntityDeleted", {
        params ["_object"];

        [_object] call KPLIB_fnc_fob_handleStartBoxRemoved;
    }] call KPLIB_fnc_core_addMissionEventHandler;
    ["KPLIB_fob_event_built", {
        private _box = KPLIB_fobLogic getVariable ["startBox", objNull];

        SVAR(startBox, objNull);
        [{deleteVehicle _this;}, _box, BOX_RESPAWN_DELAY] call CBA_fnc_waitAndExecute;
    }] call CBA_fnc_addEventHandler;
};

private _box = createVehicle [[KPLIB_b_fobBox, KPLIB_b_fobTruck] select KPLIB_param_fobVehicle, getPosATL base_boxspawn, [], 0, "CAN_COLLIDE"];
_box setDir (getDir base_boxspawn);
_box setPosATL (getPosATL base_boxspawn);
[_box, true] call KPLIB_fnc_core_clearCargo;

SVAR(startBox, _box);

[{
    params ["_box", "_handle"];

    if (_box isNotEqualTo (KPLIB_fobLogic getVariable ["startBox", objNull])) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
    };

    if ((getPosASL _box) select 2 < 0) then {
        [_handle] call CBA_fnc_removePerFrameHandler;
        deleteVehicle _box;
    };
}, BOX_WATER_CHECK_INTERVAL, _box] call CBA_fnc_addPerFrameHandler;
