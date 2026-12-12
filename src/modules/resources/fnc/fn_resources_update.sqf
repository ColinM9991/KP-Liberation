/*
    File: fn_resources_update.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Recalculates the resources, buildings and caps of every FOB on the server.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

[] call KPLIB_fnc_fob_updateUpgrades;

private _buildingTypes = [KPLIB_b_smallStorage, KPLIB_b_largeStorage, KPLIB_b_slotHeli, KPLIB_b_slotPlane];
private _totals = [0, 0, 0];
private _heliSlots = 0;
private _planeSlots = 0;

private _fobResources = ([] call KPLIB_fnc_fob_getFobs) apply {
    private _buildings = nearestObjects [_x, _buildingTypes, KPLIB_range_fob];
    private _values = [0, 0, 0];

    {
        _values = _values vectorAdd ([_x] call KPLIB_fnc_resources_getStorageValues);
    } forEach (_buildings select {(_x getVariable ["KPLIB_storage_type", -1]) == STORAGE_TYPE_FOB});

    _totals = _totals vectorAdd _values;
    _heliSlots = _heliSlots + ({typeOf _x == KPLIB_b_slotHeli} count _buildings);
    _planeSlots = _planeSlots + ({typeOf _x == KPLIB_b_slotPlane} count _buildings);

    [_x] + _values + [
        ["airControl", _x] call KPLIB_fnc_fob_hasUpgrade,
        ["recycling", _x] call KPLIB_fnc_fob_hasUpgrade
    ]
};

private _aircraftSlots = [_heliSlots, _planeSlots];
private _cities = {([_x] call KPLIB_fnc_campaign_getSectorType) isEqualTo "city"} count ([] call KPLIB_fnc_campaign_getPlayerSectors);
private _barracks = {["barracks", _x] call KPLIB_fnc_fob_hasUpgrade} count ([] call KPLIB_fnc_fob_getFobs);
private _infantryCap = (INFANTRY_CAP_BASE + INFANTRY_CAP_PER_CITY * _cities + INFANTRY_CAP_PER_BARRACKS * _barracks) * KPLIB_param_resourcesMulti;

PUBLISH(fobResources, _fobResources);
PUBLISH(totals, _totals);
PUBLISH(aircraftSlots, _aircraftSlots);
PUBLISH(infantryCap, _infantryCap);
