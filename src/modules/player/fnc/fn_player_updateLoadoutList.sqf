/*
    File: fn_player_updateLoadoutList.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Fills the loadout list with the saved loadouts that match the search text.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay ARSENAL_IDD;

if (isNull _display) exitWith {};

private _list = _display displayCtrl ARSENAL_IDC_LIST;
private _search = toLower ctrlText (_display displayCtrl ARSENAL_IDC_SEARCH);
private _respawnName = GVAR(respawnLoadoutName);
private _selected = _list lnbData [(lnbCurSelRow _list) max 0, 0];

lnbClear _list;

{
    private _name = _x select 0;

    if (_search isEqualTo "" || {_search in toLower _name}) then {
        private _tag = ["", localize "STR_ARSENAL_RESPAWN_TAG"] select (_name isEqualTo _respawnName);

        [_list, _name, "", _tag, UI_ICON_USER, UI_RGBA_MUTED, _name] call KPLIB_fnc_core_addListRow;
    };
} forEach GVAR(arsenalLoadouts);

private _rows = (lnbSize _list) select 0;
private _row = 0;

for "_i" from 0 to (_rows - 1) do {
    if ((_list lnbData [_i, 0]) isEqualTo _selected) exitWith {
        _row = _i;
    };
};

_list lnbSetCurSelRow ([-1, _row] select (_rows > 0));
(_display displayCtrl ARSENAL_IDC_LOAD) ctrlEnable (_rows > 0);
