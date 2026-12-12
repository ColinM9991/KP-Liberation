/*
    File: fn_resources_showProductionSite.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the production site selected in the production dialog.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay PRODUCTION_IDD;

if (isNull _display) exitWith {};

private _list = _display displayCtrl PRODUCTION_IDC_LIST;
private _row = lnbCurSelRow _list;

if (_row < 0) exitWith {};

private _sector = _list lnbData [_row, 0];
private _production = [] call KPLIB_fnc_resources_getProduction;
private _site = [_production, (["production", _production, PRODUCTION_SECTOR] call KPLIB_fnc_core_indexList) getOrDefault [_sector, -1], []] call KPLIB_fnc_core_selectOrDefault;

if (_site isEqualTo []) exitWith {};

private _resource = _site select PRODUCTION_RESOURCE;
private _hasStorage = (_site select PRODUCTION_STORAGE) isNotEqualTo [];
private _isIdle = !_hasStorage || {_resource isEqualTo PRODUCTION_RESOURCE_NONE};
private _capacity = count KPLIB_small_storage_positions * PRODUCTION_CRATE_VALUE;

if ((_display getVariable ["KPLIB_resources_site", ""]) isNotEqualTo _sector) then {
    _display setVariable ["KPLIB_resources_site", _sector];
    _display setVariable ["KPLIB_resources_choice", [_resource, 0] select (_resource isEqualTo PRODUCTION_RESOURCE_NONE)];
};

private _choice = _display getVariable ["KPLIB_resources_choice", 0];
private _typeName = localize (["STR_PRODUCTION_CITY", "STR_PRODUCTION_FACTORY"] select ((_site select PRODUCTION_TYPE) isEqualTo PRODUCTION_TYPE_FACTORY));
private _storageName = localize (["STR_PRODUCTION_NOSTORAGE", "STR_PRODUCTION_HASSTORAGE"] select _hasStorage);

(_display displayCtrl PRODUCTION_IDC_NAME) ctrlSetText (_site select PRODUCTION_NAME);
(_display displayCtrl PRODUCTION_IDC_TYPE) ctrlSetText format [localize "STR_PRODUCTION_SUB", _typeName, _storageName];

private _timer = _display displayCtrl PRODUCTION_IDC_TIMER;
_timer ctrlSetText ([format [localize "STR_PRODUCTION_MINUTES", _site select PRODUCTION_TIMER], localize "STR_PRODUCTION_NOTIMER"] select _isIdle);
_timer ctrlSetTextColor ([PRODUCTION_COLOR_NEUTRAL, PRODUCTION_COLOR_NEGATIVE] select _isIdle);

(_display displayCtrl PRODUCTION_IDC_TIMER_BAR) progressSetPosition ([1 - (_site select PRODUCTION_TIMER) / (KPLIB_production_interval max 1), 0] select _isIdle);

private _stock = 0;

{
    private _amount = _site select (PRODUCTION_SUPPLIES + _forEachIndex);
    _stock = _stock + _amount;

    (_display displayCtrl _x) ctrlSetText str _amount;
    (_display displayCtrl (PRODUCTION_IDC_BARS select _forEachIndex)) progressSetPosition (_amount / (_capacity max 1));
} forEach PRODUCTION_IDC_STOCK;

private _storage = _display displayCtrl PRODUCTION_IDC_STORAGE;
_storage ctrlSetText ([localize "STR_PRODUCTION_NOSTORAGE", format [localize "STR_PRODUCTION_STOCK", _stock, _capacity]] select _hasStorage);
_storage ctrlSetTextColor ([PRODUCTION_COLOR_NEGATIVE, UI_RGBA_MUTED] select (_hasStorage && {_stock < _capacity}));

private _missing = [];

{
    private _button = _display displayCtrl _x;
    private _built = _site select (PRODUCTION_FACILITIES + _forEachIndex);

    _button ctrlEnable _built;
    _button ctrlSetBackgroundColor ([UI_RGBA_BUTTON, UI_RGBA_ACTIVE] select (_built && {_forEachIndex isEqualTo _choice}));

    if (!_built) then {
        _missing pushBack toLower localize (PRODUCTION_RESOURCE_NAMES select _forEachIndex);
    };
} forEach PRODUCTION_IDC_FACILITIES;

(_display displayCtrl PRODUCTION_IDC_RESOURCE) ctrlSetText ([format [localize "STR_PRODUCTION_NEEDS", _missing joinString " / "], ""] select (_missing isEqualTo []));
(_display displayCtrl PRODUCTION_IDC_APPLY) ctrlEnable (_hasStorage && {_site select (PRODUCTION_FACILITIES + _choice)} && {_choice isNotEqualTo _resource});

private _map = _display displayCtrl PRODUCTION_IDC_MAP;

"spawn_marker" setMarkerPosLocal (markerPos _sector);
ctrlMapAnimClear _map;
_map ctrlMapAnimAdd [PRODUCTION_MAP_TIME, PRODUCTION_MAP_ZOOM, markerPos _sector];
ctrlMapAnimCommit _map;
