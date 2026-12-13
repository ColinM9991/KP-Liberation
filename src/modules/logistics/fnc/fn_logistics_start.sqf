/*
    File: fn_logistics_start.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the convoy updates on the server once the save is loaded, if logistic convoys are
        enabled.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _savedPotatoes = vehicles select {(typeOf _x) isEqualTo KPLIB_b_potato01};

if (_savedPotatoes isEqualTo []) then {
    [] call KPLIB_fnc_logistics_spawnPotato;
} else {
    [_savedPotatoes select 0] call KPLIB_fnc_logistics_registerPotato;
};

[] call KPLIB_fnc_logistics_spawnStartVehicles;

["EntityKilled", {
    params ["_object"];

    if (_object isEqualTo PGVAR(potato, objNull)) then {
        [] call KPLIB_fnc_logistics_checkPotato;
    };
}] call KPLIB_fnc_core_addMissionEventHandler;
["EntityDeleted", {
    params ["_object"];

    if (_object isEqualTo PGVAR(potato, objNull)) then {
        [_object] call KPLIB_fnc_logistics_checkPotato;
    };
}] call KPLIB_fnc_core_addMissionEventHandler;

[KPLIB_fnc_logistics_cleanVehicles, CLEANUP_INTERVAL] call CBA_fnc_addPerFrameHandler;

if (!KPLIB_param_logistic) exitWith {};

[KPLIB_fnc_logistics_updateConvoys, CONVOY_TICK_INTERVAL] call CBA_fnc_addPerFrameHandler;

["Convoy updates started", "LOGISTIC"] call KPLIB_fnc_core_log;
