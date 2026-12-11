/*
    File: fn_logistics_updateConvoyList.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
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
private _selected = lbCurSel _list;

lbClear _list;

{
    _list lbAdd (_x select CONVOY_NAME);
} forEach _convoys;

_list lbSetCurSel ((_selected max 0) min (count _convoys - 1));

[_convoys] call KPLIB_fnc_logistics_showConvoy;
