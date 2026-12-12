/*
    File: fn_player_getSavedLoadouts.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Reads the loadouts the player saved in the ACE or the vanilla arsenal, whichever one the
        mission uses.

    Parameter(s):
        None

    Returns:
        Entries of [name, loadout data] [ARRAY]
*/

if (KPLIB_ace && {KPLIB_param_arsenalType}) exitWith {
    +(profileNamespace getVariable ["ace_arsenal_saved_loadouts", []])
};

private _saved = profileNamespace getVariable ["bis_fnc_saveInventory_data", []];
private _loadouts = [];

for "_index" from 0 to (count _saved - 1) step 2 do {
    _loadouts pushBack [_saved select _index, _saved select _index];
};

_loadouts
