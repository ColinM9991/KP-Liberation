/*
    File: fn_player_loadArsenalLoadout.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives the player the saved loadout selected in the loadout dialog and checks it against the
        arsenal preset.

    Parameter(s):
        _close - Close the dialog afterwards [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_close", false, [false]]
];

private _list = (findDisplay ARSENAL_IDD) displayCtrl ARSENAL_IDC_LIST;
private _row = lnbCurSelRow _list;

if (_row < 0) exitWith {};

private _name = _list lnbData [_row, 0];
private _loadouts = GVAR(arsenalLoadouts);
private _loadout = _loadouts param [_loadouts findIf {(_x select 0) isEqualTo _name}, []];

if (_loadout isEqualTo []) exitWith {};

SVAR(lastLoadoutName, _name);

[_loadout] call KPLIB_fnc_player_applySavedLoadout;

if (!KPLIB_param_useArsenalPreset || {[GVAR(arsenalBackpack)] call KPLIB_fnc_player_checkGear}) then {
    hint format [localize "STR_HINT_LOADOUT_LOADED", _loadout select 0];
};

if (_close) then {
    closeDialog 0;
};
