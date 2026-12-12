/*
    File: fn_player_getUnitName.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Builds the name shown for a unit in the player dialogs: the squad tag for players who have
        one, otherwise the group position number when asked for.

    Parameter(s):
        _unit - Unit to name [OBJECT, defaults to objNull]
        _numbered - Prefix the group position number [BOOL, defaults to false]

    Returns:
        Display name [STRING]
*/

params [
    ["_unit", objNull, [objNull]],
    ["_numbered", false, [false]]
];

private _squad = squadParams _unit;

if (isPlayer _unit && {_squad isNotEqualTo []}) exitWith {
    format ["[%1] %2", (_squad select 0) select 0, name _unit]
};

if (_numbered) exitWith {
    format ["%1. %2", [_unit] call KPLIB_fnc_player_getUnitPositionId, name _unit]
};

name _unit
