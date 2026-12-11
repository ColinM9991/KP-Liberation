/*
    File: fn_resources_updateProductionDialog.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_resources_event_productionChanged handler. Rebuilds the site list of the production
        dialog, coloured by what each site produces, and refreshes the selected site.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay PRODUCTION_IDD;

if (isNull _display) exitWith {};

private _list = _display displayCtrl PRODUCTION_IDC_LIST;
private _selected = (lbCurSel _list) max 0;

lbClear _list;

{
    private _index = _list lbAdd (markerText (_x select PRODUCTION_SECTOR));
    private _color = PRODUCTION_COLOR_NO_STORAGE;

    if ((_x select PRODUCTION_STORAGE) isNotEqualTo []) then {
        _color = PRODUCTION_RESOURCE_COLORS select (_x select PRODUCTION_RESOURCE);
    };

    _list lbSetColor [_index, _color];
} forEach ([] call KPLIB_fnc_resources_getProduction);

_list lbSetCurSel _selected;

[] call KPLIB_fnc_resources_showProductionSite;
