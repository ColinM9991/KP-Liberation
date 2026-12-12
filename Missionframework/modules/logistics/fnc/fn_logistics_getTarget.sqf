/*
    File: fn_logistics_getTarget.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Finds the object the local player looks at and the logistics actions that are possible on it.
        A crate that is loaded or stored counts as the truck or storage area it is attached to. The
        result is shared by the action conditions and worked out again when the player looks at
        another object or TARGET_REFRESH_INTERVAL has passed.

    Parameter(s):
        None

    Returns:
        [object, action names] [ARRAY]
*/

#include "..\defines.hpp"

private _cursor = cursorObject;

if (_cursor isEqualTo PGVAR(targetCursor, objNull) && {diag_tickTime < PGVAR(targetExpiry, 0)}) exitWith {GVAR(target)};

private _carrier = attachedTo _cursor;
private _object = [_carrier, _cursor] select (isNull _carrier);
private _actions = [];
private _target = [_object, _actions];

SVAR(targetCursor, _cursor);
SVAR(targetExpiry, diag_tickTime + TARGET_REFRESH_INTERVAL);
SVAR(target, _target);

if (!alive player || {!isNull objectParent player}) exitWith {_target};

private _isCarrying = !isNull (player getVariable ["KPLIB_carriedObject", objNull]);

if (_isCarrying) then {
    _actions pushBack ACTION_DROP;
};

if (isNull _object || {_object isEqualTo player} || {(player distance _object) > TARGET_MAX_RANGE}) exitWith {_target};

private _type = toLower typeOf _object;
private _distance = player distance _object;

if ([PERMISSION_MISC] call KPLIB_fnc_command_hasPermission) then {
    if (_type in KPLIB_crates && {isNull _carrier} && {_distance < CRATE_ACTION_RADIUS}) then {
        _actions pushBack ACTION_CRATE;

        if (!_isCarrying) then {
            _actions pushBack ACTION_CARRY;
        };
    };

    if (_distance < TRUCK_ACTION_RADIUS && {(_object getVariable ["KPLIB_ammo_truck_load", 0]) > 0}) then {
        _actions pushBack ACTION_TRUCK;
    };

    if (_type in KPLIB_storageBuildings && {_distance < STORAGE_ACTION_RADIUS} && {attachedObjects _object isNotEqualTo []}) then {
        _actions pushBack ACTION_STORAGE;
    };

    if (_distance < VEHICLE_ACTION_RADIUS && {[_object] call KPLIB_fnc_logistics_canUnflip}) then {
        _actions pushBack ACTION_UNFLIP;
    };
};

if (
    (player distance2D _object) < VEHICLE_ACTION_RADIUS
    && {[PERMISSION_RECYCLE] call KPLIB_fnc_command_hasPermission}
    && {[_object] call KPLIB_fnc_logistics_canRecycle}
) then {
    _actions pushBack ACTION_RECYCLE;
};

_target
