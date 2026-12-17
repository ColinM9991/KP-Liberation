/*
    File: fn_logistics_buyTruck.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds a truck to a convoy on standby and takes its price from the FOB nearest to the player.

    Parameter(s):
        _index - Index of the convoy [NUMBER, defaults to -1]
        _player - Player who asked for it [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_index", -1, [0]],
    ["_player", objNull, [objNull]]
];

private _convoys = +PGVAR(convoys, []);
private _convoy = [_convoys, _index, []] call KPLIB_fnc_core_selectOrDefault;

if (_convoy isEqualTo [] || {(_convoy select CONVOY_STATUS) != STATUS_STANDBY}) exitWith {};

private _storages = [getPosATL _player] call KPLIB_fnc_logistics_getFobStorages;
private _available = [0, 0, 0];

{
    _available = _available vectorAdd ([_x] call KPLIB_fnc_resources_getStorageValues);
} forEach _storages;

if (_storages isEqualTo [] || {((TRUCK_PRICE vectorDiff _available) findIf {_x > 0}) != -1}) exitWith {
    ["KPLIB_core_event_hintRequested", ["STR_LOGISTIC_CANTAFFORD", []], _player] call CBA_fnc_targetEvent;
};

[_storages, TRUCK_PRICE] call KPLIB_fnc_resources_takeResources;
[_storages] call KPLIB_fnc_resources_update;

_convoy set [CONVOY_TRUCKS, (_convoy select CONVOY_TRUCKS) + 1];

[_convoys] call KPLIB_fnc_logistics_setConvoys;
