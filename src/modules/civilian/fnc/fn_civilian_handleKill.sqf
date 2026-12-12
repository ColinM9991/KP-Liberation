/*
    File: fn_civilian_handleKill.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        EntityKilled handler on the server. A dead guerilla weakens the resistance, and players
        who kill civilians or friendly guerillas lose reputation.

    Parameter(s):
        _unit - Killed entity [OBJECT, defaults to objNull]
        _killer - Entity that killed it [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]],
    ["_killer", objNull, [objNull]]
];

if !(_unit isKindOf "Man") exitWith {};

private _side = side (group _unit);
private _byPlayer = isPlayer _killer && {side _killer isEqualTo KPLIB_side_player};

if (_side isEqualTo KPLIB_side_resistance) exitWith {
    [GUERILLA_KILL_STRENGTH] call KPLIB_fnc_civilian_addGuerillaStrength;

    if (_byPlayer && {(KPLIB_side_player getFriend KPLIB_side_resistance) >= RESISTANCE_FRIENDLY}) then {
        ["KPLIB_civilian_event_message", ["STR_CR_RESISTANCE_KILLMSG", [name _unit]]] call CBA_fnc_globalEvent;
        [-KPLIB_cr_resistance_penalty, [getPosATL _unit] call KPLIB_fnc_civilian_getTown] call KPLIB_fnc_civilian_changeReputation;
    };
};

if (_side isEqualTo KPLIB_side_civilian && {_byPlayer}) then {
    ["KPLIB_civilian_event_message", ["STR_CR_KILLMSG", [name _unit]]] call CBA_fnc_globalEvent;
    [-KPLIB_cr_kill_penalty, [getPosATL _unit] call KPLIB_fnc_civilian_getTown] call KPLIB_fnc_civilian_changeReputation;
};
