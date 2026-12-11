/*
    File: fn_player_updateSquad.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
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

if (_members isNotEqualTo GVAR(squadMembers)) then {
    private _list = _display displayCtrl SQUAD_IDC_LIST;
    private _selected = _members find GVAR(squadSelected);

    SVAR(squadMembers, _members);

    lbClear _list;
    {
        _list lbAdd ([_x, true] call KPLIB_fnc_player_getUnitName);
    } forEach _members;
    _list lbSetCurSel (_selected max 0);
};

[] call KPLIB_fnc_player_showSquadMember;
