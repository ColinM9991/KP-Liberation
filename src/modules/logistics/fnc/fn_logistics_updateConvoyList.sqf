/*
    File: fn_logistics_updateConvoyList.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Fills the convoy list of the open logistic convoy dialog, keeps the selection and shows the
        selected convoy.

    Parameter(s):
        _convoys - Convoy entries [ARRAY, defaults to the current convoys]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_convoys", [] call KPLIB_fnc_logistics_getConvoys, [[]]]
];

private _display = findDisplay CONVOYS_IDD;

if (isNull _display) exitWith {};

private _list = _display displayCtrl CONVOYS_IDC_LIST;
private _selected = lnbCurSelRow _list;

lnbClear _list;

{
    private _status = _x select CONVOY_STATUS;
    private _color = [UI_RGBA_MUTED, UI_RGBA_WHITE] select (_status isNotEqualTo STATUS_STANDBY);

    [_list, _x select CONVOY_NAME, "", localize (CONVOYS_STATUS_TEXTS select _status), UI_ICON_TRUCK, _color] call KPLIB_fnc_core_addListRow;
} forEach _convoys;

_list lnbSetCurSelRow ((_selected max 0) min (count _convoys - 1));

[_convoys] call KPLIB_fnc_logistics_showConvoy;
