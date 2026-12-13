/*
    File: fn_core_initUnitBehaviour.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Stops a mission spawned unit from fleeing and, unless the parameter allows it, friendly units from switching to auto combat.

    Parameter(s):
        _unit - Unit local to this machine [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_unit", objNull, [objNull]]
];

if (isNull _unit) exitWith {};

if (!KPLIB_param_autodanger && {(side _unit) isEqualTo KPLIB_side_player}) then {
    _unit disableAI "AUTOCOMBAT";
};

_unit allowFleeing 0;
