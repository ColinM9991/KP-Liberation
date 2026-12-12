/*
    File: fn_fob_spawnBox.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns the FOB box or truck at the start base and watches it until the first FOB is built.
        A box that is destroyed or falls into the sea is replaced after a short delay.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (PGVAR(fobs, []) isNotEqualTo []) exitWith {};

private _box = ([KPLIB_b_fobBox, KPLIB_b_fobTruck] select KPLIB_param_fobVehicle) createVehicle (getPosATL base_boxspawn);
_box setDir (getDir base_boxspawn);
_box setPosATL (getPosATL base_boxspawn);
[_box, true] call KPLIB_fnc_core_clearCargo;
[_box] call KPLIB_fnc_core_addObjectInit;

[{
    params ["_box", "_handle"];

    if (PGVAR(fobs, []) isNotEqualTo []) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
        [{deleteVehicle _this;}, _box, BOX_RESPAWN_DELAY] call CBA_fnc_waitAndExecute;
    };

    if (alive _box && {(getPosASL _box) select 2 >= 0}) exitWith {};

    [_handle] call CBA_fnc_removePerFrameHandler;
    [KPLIB_fnc_fob_spawnBox, [], BOX_RESPAWN_DELAY] call CBA_fnc_waitAndExecute;
}, BOX_CHECK_INTERVAL, _box] call CBA_fnc_addPerFrameHandler;
