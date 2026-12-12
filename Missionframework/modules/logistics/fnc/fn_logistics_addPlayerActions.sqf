/*
    File: fn_logistics_addPlayerActions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds the logistics actions to a player unit: crate handling, truck unloading, storage areas,
        recycling and unflipping. Each action shows while the player looks at a matching object.

    Parameter(s):
        _player - Player unit to add the actions to [OBJECT, defaults to player]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_player", player, [objNull]]
];

{
    _x params ["_title", "_action", "_code", "_priority", ["_hideOnUse", true], ["_icon", ""]];

    _player addAction [
        format ["<t color='#FFFF00'>%1</t>%2", localize _title, _icon],
        _code,
        nil,
        _priority,
        true,
        _hideOnUse,
        "",
        format ["'%1' in (([] call KPLIB_fnc_logistics_getTarget) select 1)", _action]
    ];
} forEach [
    ["STR_ACTION_UNLOAD_BOX", ACTION_TRUCK, {
        [TARGET] call KPLIB_fnc_logistics_unloadTruck;
    }, -500],
    ["STR_ACTION_LOAD_BOX", ACTION_CRATE, {
        private _loaded = [TARGET] call KPLIB_fnc_logistics_loadCrate;

        [localize (["STR_BOX_CANTLOAD", "STR_BOX_LOADED"] select _loaded)] call KPLIB_fnc_core_showHint;
    }, -501],
    ["STR_ACTION_STORE_CRATE", ACTION_CRATE, {
        private _storage = (nearestObjects [player, KPLIB_storageBuildings, CRATE_STORE_RADIUS]) param [0, objNull];

        [TARGET, _storage, true] call KPLIB_fnc_resources_storeCrate;
    }, -502],
    ["STR_ACTION_CRATE_VALUE", ACTION_CRATE, {
        [TARGET] call KPLIB_fnc_resources_showCrateValue;
        [{hintSilent "";}, [], CRATE_VALUE_HINT_DURATION] call CBA_fnc_waitAndExecute;
    }, -503],
    ["STR_ACTION_CRATE_PUSH", ACTION_CRATE, {
        private _crate = TARGET;

        _crate setPos (_crate getPos [CRATE_PUSH_DISTANCE, player getDir _crate]);
    }, -504, false],
    ["STR_ACTION_CRATE_CARRY", ACTION_CARRY, {
        [TARGET, player] call KPLIB_fnc_logistics_carryCrate;
    }, -504, false],
    ["STR_ACTION_CRATE_DROP", ACTION_DROP, {
        [player] call KPLIB_fnc_logistics_dropCrate;
    }, -504, false],
    ["STR_ACTION_UNSTORE_SUPPLY", ACTION_STORAGE, {
        [KPLIB_b_crateSupply, TARGET, true] call KPLIB_fnc_resources_unloadCrate;
    }, -504],
    ["STR_ACTION_UNSTORE_AMMO", ACTION_STORAGE, {
        [KPLIB_b_crateAmmo, TARGET, true] call KPLIB_fnc_resources_unloadCrate;
    }, -505],
    ["STR_ACTION_UNSTORE_FUEL", ACTION_STORAGE, {
        [KPLIB_b_crateFuel, TARGET, true] call KPLIB_fnc_resources_unloadCrate;
    }, -506],
    ["STR_ACTION_SORT_STORAGE", ACTION_STORAGE, {
        [TARGET] call KPLIB_fnc_resources_sortStorage;
    }, -507],
    ["STR_RECYCLE", ACTION_RECYCLE, {
        [TARGET] call KPLIB_fnc_logistics_openRecycle;
    }, -900, true, " <img size='2' image='res\ui_recycle.paa'/>"],
    ["STR_UNFLIP", ACTION_UNFLIP, {
        private _vehicle = TARGET;

        ["KPLIB_logistics_event_unflipRequested", [_vehicle], _vehicle] call CBA_fnc_targetEvent;
    }, -950, true, " <img size='2' image='res\ui_flipveh.paa'/>"]
];
