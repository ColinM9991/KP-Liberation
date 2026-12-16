/*
    File: fn_logistics_recycle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Recycles an object on the server and stores what it returns.

    Parameter(s):
        _object - Object to recycle [OBJECT, defaults to objNull]
        _player - Player who asked for it [OBJECT, defaults to objNull]
        _buildEdit - Validate a removal from the build editor [BOOL, defaults to false]

    Returns:
        True if the object was recycled [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]],
    ["_player", objNull, [objNull]],
    ["_buildEdit", false, [false]]
];

if (!isServer || {!isPlayer _player} || {!alive _object}) exitWith {false};
if !([_player, PERMISSION_RECYCLE] call KPLIB_fnc_command_playerHasPermission) exitWith {false};

private _fob = [getPosATL _player] call KPLIB_fnc_fob_getNearest;

if !([_object, _player, _fob] call KPLIB_fnc_logistics_canRecycle) exitWith {false};

private _allowed = if (_buildEdit) then [{
    [_object] call KPLIB_fnc_build_isEditable
    && {[_player] call KPLIB_fnc_command_hasDirectAccess || {[_player, "construction"] call KPLIB_fnc_command_playerHasPermission}}
}, {
    (_player distance2D _object) < VEHICLE_ACTION_RADIUS
}];

if (!_allowed) exitWith {false};

private _value = [_object] call KPLIB_fnc_logistics_getRecycleValue;

if (_value isNotEqualTo [0, 0, 0] && {!(([_fob] call KPLIB_fnc_resources_getFobResources) select 5)}) exitWith {
    ["KPLIB_core_event_hintRequested", ["STR_NORECBUILDING_ERROR", []], _player] call CBA_fnc_targetEvent;
    false
};

private _storages = [_fob, KPLIB_range_fob * RECYCLE_STORAGE_RANGE_FACTOR] call KPLIB_fnc_logistics_getFobStorages;

if (([_storages] call KPLIB_fnc_resources_getStorageSpace) < ([_value] call KPLIB_fnc_logistics_getCrateCount)) exitWith {
    ["KPLIB_core_event_hintRequested", ["STR_CANCEL_ERROR", []], _player] call CBA_fnc_targetEvent;
    false
};

_object setVariable ["KPLIB_logistics_recycled", true];
deleteVehicle _object;

[_storages, _value] call KPLIB_fnc_resources_storeResources;
[] call KPLIB_fnc_resources_refresh;

["stats_vehicles_recycled"] call KPLIB_fnc_campaign_addStat;

true
