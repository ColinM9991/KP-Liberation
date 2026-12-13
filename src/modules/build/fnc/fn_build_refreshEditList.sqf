/*
    File: fn_build_refreshEditList.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-13
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Fills the existing items list of the cart with the pending moves and removals.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\ui\defines.hpp"
#include "..\defines.hpp"

private _display = GVAR(display);
if (isNull _display) exitWith {};

private _editList = _display displayCtrl BUILD_EDIT_IDC;
lnbClear _editList;

{
    private _isRemoval = (_x getVariable ["KPLIB_build_editAction", "move"]) isEqualTo "remove";
    ([typeOf _x] call KPLIB_fnc_build_getItemDetails) params ["_displayName", "_iconPath"];

    private _rowIndex = _editList lnbAddRow [_displayName, localize (["STR_BUILD_EDIT_MOVE", "STR_BUILD_EDIT_REMOVE"] select _isRemoval)];

    if (_iconPath isNotEqualTo "") then {
        _editList lnbSetPicture [[_rowIndex, 0], _iconPath];
    };

    if (_isRemoval) then {
        _editList lnbSetColor [[_rowIndex, 1], UI_RGBA_AMMO];
    };
} forEach GVAR(editCart);
