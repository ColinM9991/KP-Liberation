/*
    File: fn_resources_updateProduction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Refreshes the storage position and stored resources of every production site on the server.
        On a production tick every site with a storage also counts down its timer and produces a crate when it runs out.
        Does nothing while no player is connected or once the campaign has ended.

    Parameter(s):
        _tick - Whether this is a production tick [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_tick", false, [false]]
];

if (KPLIB_endgame != 0) exitWith {};

private _production = PGVAR(production, []);

if (_production isEqualTo [] || {([] call KPLIB_fnc_core_getPlayerCount) == 0}) exitWith {};

private _updated = _production apply {
    private _site = +_x;
    private _sector = _site select PRODUCTION_SECTOR;
    private _storage = [_sector] call KPLIB_fnc_resources_getSectorStorage;
    private _storageData = [];
    private _values = [0, 0, 0];

    if (!isNull _storage) then {
        _storageData = [getPosATL _storage, getDir _storage, vectorUpVisual _storage];

        if (_tick) then {
            [_site, _storage] call KPLIB_fnc_resources_produce;
        };

        _values = [_storage] call KPLIB_fnc_resources_getStorageValues;
    };

    _site set [PRODUCTION_NAME, markerText _sector];
    _site set [PRODUCTION_STORAGE, _storageData];
    _site set [PRODUCTION_SUPPLIES, _values select 0];
    _site set [PRODUCTION_AMMO, _values select 1];
    _site set [PRODUCTION_FUEL, _values select 2];

    if (KPLIB_production_debug) then {
        [format ["Production update: %1 - tick: %2", _site, _tick], "PRODUCTION"] call KPLIB_fnc_core_log;
    };

    _site
};

[_updated] call KPLIB_fnc_resources_setProduction;
