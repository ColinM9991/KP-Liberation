/*
    File: fn_resources_buildFacility.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_resources_event_facilityRequested handler. Builds a supply, ammo or fuel facility at a production site.
        The server checks the cost against the crates in the sector storage and takes it from them. A facility costs FACILITY_COST of each resource
        and FACILITY_COST_OWN_RESOURCE of the resource it will produce.

    Parameter(s):
        _sector   - Sector marker of the production site [STRING, defaults to ""]
        _facility - "supply", "ammo" or "fuel" [STRING, defaults to ""]
        _player   - Requesting player [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]],
    ["_facility", "", [""]],
    ["_player", objNull, [objNull]]
];

private _resource = ["supply", "ammo", "fuel"] find _facility;

if (_resource == -1 || {isNull _player}) exitWith {};

private _production = +PGVAR(production, []);
private _index = _production findIf {(_x select PRODUCTION_SECTOR) == _sector};

if (_index == -1) exitWith {};

private _cost = [FACILITY_COST, FACILITY_COST, FACILITY_COST];
_cost set [_resource, FACILITY_COST_OWN_RESOURCE];

private _storage = [_sector] call KPLIB_fnc_resources_getSectorStorage;
private _missing = (([_storage] call KPLIB_fnc_resources_getStorageValues) vectorDiff _cost) findIf {_x < 0};

if (isNull _storage || {_missing != -1}) exitWith {
    [format ([localize "STR_PRODUCTION_FACBUILD_ERROR"] + _cost)] remoteExec ["hint", _player];
};

["stats_supplies_spent", (_cost select 0)] call KPLIB_fnc_campaign_addStat;
["stats_ammo_spent", (_cost select 1)] call KPLIB_fnc_campaign_addStat;
["stats_fuel_spent", (_cost select 2)] call KPLIB_fnc_campaign_addStat;

private _crates = attachedObjects _storage;
reverse _crates;

{
    private _crateResource = KPLIB_crates find (toLower typeOf _x);
    private _remaining = if (_crateResource == -1) then {0} else {_cost select _crateResource};

    if (_remaining > 0) then {
        private _value = _x getVariable ["KPLIB_crate_value", 0];

        if (_value > _remaining) then {
            _x setVariable ["KPLIB_crate_value", _value - _remaining, true];
            _cost set [_crateResource, 0];
        } else {
            detach _x;
            deleteVehicle _x;
            _cost set [_crateResource, _remaining - _value];
        };
    };
} forEach _crates;

{
    (KPLIB_small_storage_positions select _forEachIndex) params ["_posX", "_posY"];

    detach _x;
    _x attachTo [_storage, [_posX, _posY, [typeOf _x] call KPLIB_fnc_resources_getCrateHeight]];
} forEach attachedObjects _storage;

(_production select _index) set [PRODUCTION_FACILITIES + _resource, true];

[_production] call KPLIB_fnc_resources_setProduction;
[] call KPLIB_fnc_resources_updateProduction;

[localize "STR_PRODUCTION_FACBUILD_SUCCESS"] remoteExec ["hint", _player];
