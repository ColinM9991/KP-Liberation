/*
    File: fn_player_applySavedLoadout.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives the player one of the loadouts returned by KPLIB_fnc_player_getSavedLoadouts.

    Parameter(s):
        _loadout - [name, loadout data] [ARRAY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_loadout", [], [[]]]
];

_loadout params [["_name", ""], ["_data", []]];

if (_name isEqualTo "") exitWith {};

if (KPLIB_ace && {KPLIB_param_arsenalType}) then {
    [player, _data, KP_liberation_fill_mags] call CBA_fnc_setLoadout;
} else {
    [player, [profileNamespace, _name]] call BIS_fnc_loadInventory;
};
