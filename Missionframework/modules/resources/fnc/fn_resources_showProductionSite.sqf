/*
    File: fn_resources_showProductionSite.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the production site selected in the production dialog: type, product, storage space,
        timer, facilities, stored resources and its position on the map.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay PRODUCTION_IDD;

if (isNull _display) exitWith {};

private _production = [] call KPLIB_fnc_resources_getProduction;
private _index = lbCurSel (_display displayCtrl PRODUCTION_IDC_LIST);

if (_index < 0 || {_index >= count _production}) exitWith {};

private _site = _production select _index;
private _sector = _site select PRODUCTION_SECTOR;
private _resource = _site select PRODUCTION_RESOURCE;
private _hasStorage = (_site select PRODUCTION_STORAGE) isNotEqualTo [];
private _idle = !_hasStorage || {_resource isEqualTo PRODUCTION_RESOURCE_NONE};
private _idleColor = [PRODUCTION_COLOR_NEUTRAL, PRODUCTION_COLOR_NEGATIVE] select _idle;

private _product = localize "STR_PRODUCTION_NOTHING";
private _timer = localize "STR_PRODUCTION_NOTIMER";
private _storage = localize "STR_PRODUCTION_NOSTORAGE";
private _storageColor = PRODUCTION_COLOR_NEGATIVE;

if (!_idle) then {
    _product = localize (PRODUCTION_RESOURCE_NAMES select _resource);
    _timer = format [localize "STR_PRODUCTION_MINUTES", _site select PRODUCTION_TIMER];
};

if (_hasStorage) then {
    private _crates = count (attachedObjects ([_sector] call KPLIB_fnc_resources_getSectorStorage));
    private _capacity = count KPLIB_small_storage_positions;

    _storage = format ["%1 / %2", _crates, _capacity];
    _storageColor = [PRODUCTION_COLOR_NEUTRAL, PRODUCTION_COLOR_NEGATIVE] select (_crates >= _capacity);
};

private _typeName = ["STR_PRODUCTION_CITY", "STR_PRODUCTION_FACTORY"] select ((_site select PRODUCTION_TYPE) isEqualTo PRODUCTION_TYPE_FACTORY);

(_display displayCtrl PRODUCTION_IDC_NAME) ctrlSetText (_site select PRODUCTION_NAME);
(_display displayCtrl PRODUCTION_IDC_TYPE) ctrlSetText (localize _typeName);

{
    _x params ["_idc", "_text", "_color"];

    private _control = _display displayCtrl _idc;
    _control ctrlSetText _text;
    _control ctrlSetTextColor _color;
} forEach [
    [PRODUCTION_IDC_RESOURCE, _product, _idleColor],
    [PRODUCTION_IDC_TIMER, _timer, _idleColor],
    [PRODUCTION_IDC_STORAGE, _storage, _storageColor]
];

{
    private _built = _site select (PRODUCTION_FACILITIES + _forEachIndex);

    (_display displayCtrl _x) ctrlSetTextColor ([PRODUCTION_COLOR_NEGATIVE, PRODUCTION_COLOR_POSITIVE] select _built);
} forEach PRODUCTION_IDC_FACILITIES;

{
    private _amount = _site select (PRODUCTION_SUPPLIES + _forEachIndex);
    private _crates = ceil (_amount / PRODUCTION_CRATE_VALUE);
    private _cratesText = format [localize (["STR_PRODUCTION_CRATES", "STR_PRODUCTION_CRATE"] select (_crates == 1)), _crates];

    (_display displayCtrl _x) ctrlSetText (format ["%1 (%2)", _amount, _cratesText]);
} forEach PRODUCTION_IDC_STOCK;

private _map = _display displayCtrl PRODUCTION_IDC_MAP;

"spawn_marker" setMarkerPosLocal (markerPos _sector);
ctrlMapAnimClear _map;
_map ctrlMapAnimAdd [PRODUCTION_MAP_TIME, PRODUCTION_MAP_ZOOM, markerPos _sector];
ctrlMapAnimCommit _map;
