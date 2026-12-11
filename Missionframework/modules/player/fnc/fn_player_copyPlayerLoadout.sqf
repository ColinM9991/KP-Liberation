/*
    File: fn_player_copyPlayerLoadout.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives the player the loadout of the player selected in the loadout dialog.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _index = lbCurSel ((findDisplay ARSENAL_IDD) displayCtrl ARSENAL_IDC_PLAYERS);
private _players = GVAR(arsenalPlayers);

if (_index < 0 || {_index >= count _players}) exitWith {};

private _source = _players select _index;

if (!alive _source) exitWith {};

player setUnitLoadout [getUnitLoadout _source, true];

hint format [localize "STR_LOAD_PLAYER_LOADOUT_HINT", name _source];
