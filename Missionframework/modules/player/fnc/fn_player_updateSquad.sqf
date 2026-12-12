/*
    File: fn_player_updateSquad.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Refreshes the squad management dialog: rebuilds the member list when the squad changed and
        updates the details of the selected member.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay SQUAD_IDD;

if (isNull _display) exitWith {};

if (!alive player) exitWith {
    closeDialog 0;
};

private _members = (units group player) select {alive _x};
private _list = _display displayCtrl SQUAD_IDC_LIST;

if (_members isNotEqualTo GVAR(squadMembers)) then {
    private _selected = _members find GVAR(squadSelected);

    SVAR(squadMembers, _members);

    lnbClear _list;
    {
        [_list, [_x, true] call KPLIB_fnc_player_getUnitName, getText (configOf _x >> "displayName"), "", UI_ICON_USER] call KPLIB_fnc_core_addListRow;
    } forEach _members;
    _list lnbSetCurSelRow (_selected max 0);
};

{
    private _health = 1 - damage _x;

    _list lnbSetTextRight [[_forEachIndex, 1], format ["%1%2", round (_health * 100), "%"]];
    _list lnbSetColorRight [[_forEachIndex, 1], [_health] call KPLIB_fnc_player_getHealthColor];
} forEach _members;

[] call KPLIB_fnc_player_showSquadMember;
