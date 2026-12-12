/*
    File: fn_resources_updateProductionDialog.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_resources_event_productionChanged handler. Refreshes the production dialog.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay PRODUCTION_IDD;

if (isNull _display) exitWith {};

private _list = _display displayCtrl PRODUCTION_IDC_LIST;
private _filter = toLower ctrlText (_display displayCtrl PRODUCTION_IDC_FILTER);
private _selected = _list lnbData [(lnbCurSelRow _list) max 0, 0];

lnbClear _list;

{
    private _sector = _x select PRODUCTION_SECTOR;
    private _name = markerText _sector;

    if (_filter isEqualTo "" || {_filter in toLower _name}) then {
        private _resource = _x select PRODUCTION_RESOURCE;
        private _hasStorage = (_x select PRODUCTION_STORAGE) isNotEqualTo [];
        private _isIdle = !_hasStorage || {_resource isEqualTo PRODUCTION_RESOURCE_NONE};
        private _color = [PRODUCTION_RESOURCE_COLORS select _resource, PRODUCTION_COLOR_NO_STORAGE] select !_hasStorage;
        private _timer = ["", format [localize "STR_PRODUCTION_MINUTES", _x select PRODUCTION_TIMER]] select !_isIdle;

        [_list, _name, "", _timer, PRODUCTION_RESOURCE_ICONS select _resource, _color, _sector] call KPLIB_fnc_core_addListRow;
    };
} forEach ([] call KPLIB_fnc_resources_getProduction);

private _rows = (lnbSize _list) select 0;
private _row = 0;

for "_i" from 0 to (_rows - 1) do {
    if ((_list lnbData [_i, 0]) isEqualTo _selected) exitWith {
        _row = _i;
    };
};

_list lnbSetCurSelRow ([-1, _row] select (_rows > 0));

[] call KPLIB_fnc_resources_showProductionSite;
