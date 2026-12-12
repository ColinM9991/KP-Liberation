/*
    File: fn_logistics_cleanVehicles.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Counts how long the vehicles of the player preset have stood empty away from every FOB and the
        start base, and removes the ones that passed the time of the vehicle cleanup setting.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (KPLIB_param_vehicleCleanup <= 0) exitWith {};

private _classes = KPLIB_b_light_classes + KPLIB_b_heavy_classes + KPLIB_b_air_classes;
private _range = KPLIB_range_fob * CLEANUP_RANGE_FACTOR;
private _limit = CLEANUP_TICKS_PER_SETTING * KPLIB_param_vehicleCleanup;

{
    private _fob = [getPos _x] call KPLIB_fnc_fob_getNearest;
    private _isAbandoned = _fob isNotEqualTo []
        && {_x distance _fob > _range}
        && {_x distance startbase > _range}
        && {toLower (typeOf _x) in _classes}
        && {crew _x isEqualTo []};
    private _ticks = [0, (_x getVariable ["KPLIB_logistics_emptyTicks", 0]) + 1] select _isAbandoned;

    _x setVariable ["KPLIB_logistics_emptyTicks", _ticks];

    if (_ticks >= _limit) then {
        deleteVehicle _x;
    };
} forEach vehicles;
