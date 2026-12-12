/*
    File: fn_player_openArsenal.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the arsenal or the loadout dialog for the player.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

SVAR(arsenalBackpack, backpack player);

if (KPLIB_param_directArsenal) exitWith {
    [] call KPLIB_fnc_player_openArsenalEditor;
};

createDialog "liberation_arsenal";

private _display = findDisplay ARSENAL_IDD;
private _loadouts = [] call KPLIB_fnc_player_getSavedLoadouts;
_loadouts sort true;
SVAR(arsenalLoadouts, _loadouts);

private _list = _display displayCtrl ARSENAL_IDC_LIST;
[] call KPLIB_fnc_player_updateLoadoutList;
(_display displayCtrl ARSENAL_IDC_SEARCH) ctrlAddEventHandler ["EditChanged", {
    [] call KPLIB_fnc_player_updateLoadoutList;
}];
_list ctrlAddEventHandler ["MouseButtonDblClick", {
    [true] call KPLIB_fnc_player_loadArsenalLoadout;
}];

private _players = allPlayers - (entities "HeadlessClient_F") - [player];
SVAR(arsenalPlayers, _players);

private _combo = _display displayCtrl ARSENAL_IDC_PLAYERS;
{
    _combo lbAdd ([_x] call KPLIB_fnc_player_getUnitName);
} forEach _players;
_combo lbSetCurSel 0;
_combo ctrlEnable (_players isNotEqualTo []);
(_display displayCtrl ARSENAL_IDC_COPY) ctrlEnable (_players isNotEqualTo []);
