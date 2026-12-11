/*
    File: fn_resources_update.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Recalculates the stored resources and buildings of every FOB, the global totals, the aircraft slots and the infantry cap on the server.
        Each value is published only when it changed, which replaces their entries in the former synchronise_vars loop.
        Only storage, slot, air control and logistic station classes are searched for, instead of every object in FOB range.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _buildingTypes = [KPLIB_b_smallStorage, KPLIB_b_largeStorage, KPLIB_b_slotHeli, KPLIB_b_slotPlane, KPLIB_b_airControl, KPLIB_b_logiStation];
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
        (_buildings findIf {typeOf _x == KPLIB_b_airControl}) != -1,
        (_buildings findIf {typeOf _x == KPLIB_b_logiStation}) != -1
    ]
};

private _aircraftSlots = [_heliSlots, _planeSlots];
private _cities = {_x in KPLIB_sectors_city} count ([] call KPLIB_fnc_campaign_getPlayerSectors);
private _infantryCap = (INFANTRY_CAP_BASE + INFANTRY_CAP_PER_CITY * _cities) * KPLIB_param_resourcesMulti;

PUBLISH(fobResources, _fobResources);
PUBLISH(totals, _totals);
PUBLISH(aircraftSlots, _aircraftSlots);
PUBLISH(infantryCap, _infantryCap);
