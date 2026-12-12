/*
    File: fn_resources_save.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_save handler. Adds the production sites and their facilities to the save data.

    Parameter(s):
        _data - Save data to fill [HASHMAP, defaults to empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

_data set ["production", PGVAR(production, [])];
_data set ["productionMarkers", PGVAR(productionMarkers, [])];

private _storages = [];
{
    {
        _storages pushBack ([typeOf _x, getPosWorld _x, vectorDirVisual _x, vectorUpVisual _x] + ([_x] call KPLIB_fnc_resources_getStoredAmounts));
    } forEach (([_x, KPLIB_range_fob * SAVE_RANGE_FACTOR] call KPLIB_fnc_resources_getFobStorages) select {alive _x});
} forEach ([] call KPLIB_fnc_fob_getFobs);

private _crates = [];
{
    {
        _crates pushBack [typeOf _x, _x getVariable ["KPLIB_crate_value", 0], getPosATL _x];
    } forEach ((nearestObjects [markerPos _x, KPLIB_crates, KPLIB_range_sectorCapture]) select {isNull attachedTo _x});
} forEach (([] call KPLIB_fnc_campaign_getPlayerSectors) select {([_x] call KPLIB_fnc_campaign_getSectorType) in ["factory", "city"]});

_data set ["storages", _storages];
_data set ["crates", _crates];
