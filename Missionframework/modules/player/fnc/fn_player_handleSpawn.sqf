/*
    File: fn_player_handleSpawn.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Prepares the player unit after the first spawn and after every respawn: the respawn loadout or
        a bare kit, the player actions, and the fatigue and weapon sway settings. The actions are taken
        off the previous unit, so that a corpse does not keep evaluating them.

    Parameter(s):
        _unit - New player unit [OBJECT, defaults to player]
        _corpse - Previous player unit, null on the first spawn [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", player, [objNull]],
    ["_corpse", objNull, [objNull]]
];

private _loadout = GVAR(respawnLoadout);

if (_loadout isEqualTo []) then {
    removeAllWeapons _unit;
    removeAllItems _unit;
    removeAllAssignedItems _unit;
    removeVest _unit;
    removeBackpack _unit;
    removeHeadgear _unit;
    removeGoggles _unit;

    {
        _unit linkItem _x;
    } forEach RESPAWN_BASIC_ITEMS;
} else {
    [{
        params ["_unit", "_loadout"];

        _unit setUnitLoadout [_loadout, true];
    }, [_unit, _loadout], RESPAWN_LOADOUT_DELAY] call CBA_fnc_waitAndExecute;
};

removeAllActions _corpse;
[_unit] call KPLIB_fnc_player_addActions;

if (!KPLIB_param_fatigue) then {
    _unit enableStamina false;
};

if (!KPLIB_param_weaponSway) then {
    _unit setCustomAimCoef AIM_COEF_WITHOUT_SWAY;
};
