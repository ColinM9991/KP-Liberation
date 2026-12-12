/*
    File: fn_logistics_recycle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Recycles an object on the server. Checks that the FOB of the requesting player has a logistic
        station and enough storage space, deletes the object and stores what it returns.

    Parameter(s):
        _object - Object to recycle [OBJECT, defaults to objNull]
        _player - Player who asked for it [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]],
    ["_player", objNull, [objNull]]
];

if (!alive _object || {isNull _player}) exitWith {};

private _fob = [getPosATL _player] call KPLIB_fnc_fob_getNearest;

if (_fob isEqualTo []) exitWith {};

private _value = [_object] call KPLIB_fnc_logistics_getRecycleValue;

if (_value isNotEqualTo [0, 0, 0] && {!(([_fob] call KPLIB_fnc_resources_getFobResources) select 5)}) exitWith {
    [localize "STR_NORECBUILDING_ERROR"] remoteExec ["hint", _player];
};

private _storages = [_fob, KPLIB_range_fob * RECYCLE_STORAGE_RANGE_FACTOR] call KPLIB_fnc_logistics_getFobStorages;

if (([_storages] call KPLIB_fnc_resources_getStorageSpace) < ([_value] call KPLIB_fnc_logistics_getCrateCount)) exitWith {
    [localize "STR_CANCEL_ERROR"] remoteExec ["hint", _player];
};

deleteVehicle _object;

[_storages, _value] call KPLIB_fnc_resources_storeResources;
[] call KPLIB_fnc_resources_refresh;

["stats_vehicles_recycled"] call KPLIB_fnc_campaign_addStat;
