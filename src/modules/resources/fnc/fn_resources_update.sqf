/*
    File: fn_resources_update.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Updates FOB balances, aircraft slots and the infantry cap.

    Parameter(s):
        _changes - Positions or storage objects to refresh [ARRAY, defaults to []]
        _fullScan - Refresh every FOB [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_changes", [], [[]]],
    ["_fullScan", false, [false]]
];

if (!isServer) exitWith {};

private _fobs = [] call KPLIB_fnc_fob_getFobs;
private _previous = GVAR(fobBalances);
private _balances = createHashMap;
private _buildings = createHashMap;
private _classes = KPLIB_storageBuildings + KPLIB_upgradeBuildings;

{
    private _fob = _x;
    private _balance = _previous getOrDefault [_fob, []];

    if (!_fullScan && {_balance isNotEqualTo []} && {(_changes findIf {_x distance2D _fob <= KPLIB_range_fob}) isEqualTo -1}) then {
        _balances set [_fob, _balance];
        continue;
    };

    private _nearby = nearestObjects [_fob, _classes, KPLIB_range_fob];
    private _values = [0, 0, 0];
    private _helis = 0;
    private _planes = 0;

    {
        if ((_x getVariable ["KPLIB_storage_type", -1]) isEqualTo STORAGE_TYPE_FOB) then {
            _values = _values vectorAdd ([_x] call KPLIB_fnc_resources_getStorageValues);
        };

        private _type = typeOf _x;

        if (_type isEqualTo KPLIB_b_slotHeli) then {
            _helis = _helis + 1;
        };

        if (_type isEqualTo KPLIB_b_slotPlane) then {
            _planes = _planes + 1;
        };
    } forEach _nearby;

    _buildings set [_fob, _nearby];
    _balances set [_fob, [_values, _helis, _planes]];
} forEach _fobs;

SVAR(fobBalances, _balances);

private _upgrades = [_buildings] call KPLIB_fnc_fob_updateUpgrades;
private _totals = [0, 0, 0];
private _heliSlots = 0;
private _planeSlots = 0;
private _barracks = 0;

private _fobResources = _fobs apply {
    (_balances get _x) params ["_values", "_helis", "_planes"];
    private _names = _upgrades getOrDefault [_x, []];

    _totals = _totals vectorAdd _values;
    _heliSlots = _heliSlots + _helis;
    _planeSlots = _planeSlots + _planes;

    if ("barracks" in _names) then {
        _barracks = _barracks + 1;
    };

    [_x] + _values + ["airControl" in _names, "recycling" in _names]
};

private _aircraftSlots = [_heliSlots, _planeSlots];
private _cities = {([_x] call KPLIB_fnc_campaign_getSectorType) isEqualTo "city"} count ([] call KPLIB_fnc_campaign_getPlayerSectors);
private _infantryCap = (INFANTRY_CAP_BASE + INFANTRY_CAP_PER_CITY * _cities + INFANTRY_CAP_PER_BARRACKS * _barracks) * KPLIB_param_resourcesMulti;

PUBLISH(fobResources, _fobResources);
PUBLISH(totals, _totals);
PUBLISH(aircraftSlots, _aircraftSlots);
PUBLISH(infantryCap, _infantryCap);
