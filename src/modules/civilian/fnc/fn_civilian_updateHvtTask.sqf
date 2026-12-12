/*
    File: fn_civilian_updateHvtTask.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Per frame handler of the officer task, run once a second. The officer stays for a while,
        counted only while no player is near, and is gone after that.

    Parameter(s):
        _arguments - Officer, his group, the vehicle and seconds left [ARRAY]
        _handle - Handle of the per frame handler [NUMBER]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params ["_arguments", "_handle"];
_arguments params ["_officer", "_group", "_vehicle", "_remaining"];

if (alive _officer && {_remaining > 0}) exitWith {
    if (([_vehicle, HVT_PLAYER_RANGE] call KPLIB_fnc_core_getNearbyPlayers) isEqualTo []) then {
        _arguments set [3, _remaining - 1];
    };
};

[_handle] call CBA_fnc_removePerFrameHandler;

deleteMarker HVT_MARKER;
deleteMarker HVT_ZONE_MARKER;

if (alive _officer) exitWith {
    deleteVehicle _vehicle;

    {
        deleteVehicle _x;
    } forEach (units _group);

    ["KPLIB_core_event_notificationRequested", ["lib_civ_hvt_fail", []]] call CBA_fnc_globalEvent;
};

[HVT_READINESS_FACTOR] call KPLIB_fnc_enemy_scaleReadiness;

["KPLIB_core_event_notificationRequested", ["lib_civ_hvt_success", []]] call CBA_fnc_globalEvent;
