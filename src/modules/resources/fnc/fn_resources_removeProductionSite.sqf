/*
    File: fn_resources_removeProductionSite.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes a lost sector from the production sites on the server and deletes its storage with all stored crates.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

private _production = PGVAR(production, []);

if !(_sector in (["production", _production, PRODUCTION_SECTOR] call KPLIB_fnc_core_indexList)) exitWith {};

private _storage = [_sector] call KPLIB_fnc_resources_getSectorStorage;

if (!isNull _storage) then {
    {
        detach _x;
        deleteVehicle _x;
    } forEach attachedObjects _storage;

    deleteVehicle _storage;
};

[_production select {(_x select PRODUCTION_SECTOR) != _sector}] call KPLIB_fnc_resources_setProduction;
