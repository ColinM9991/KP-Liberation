/*
    File: fn_core_handleKill.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        EntityKilled handler on the server. Removes the body or wreck of anything but a player after the
        cleanup delay. Civilians are left to GRAD civs when it runs them.

    Parameter(s):
        _unit - Killed unit or vehicle [OBJECT, defaults to objNull]
        _killer - Killer [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_unit", objNull, [objNull]],
    ["_killer", objNull, [objNull]]
];

if (KPLIB_kill_debug) then {
    [format ["Kill - _unit: %1 (%2) - _killer: %3 (%4)", typeOf _unit, _unit, typeOf _killer, _killer], "KILL"] call KPLIB_fnc_core_log;
};

if (isPlayer _unit) exitWith {};

[{
    params ["_unit"];

    if (side group _unit isEqualTo KPLIB_side_civilian && {!KPLIB_use_liberation_civilians}) exitWith {};

    if (_unit isKindOf "CAManBase") exitWith {
        hideBody _unit;
    };

    deleteVehicle _unit;
}, [_unit], KPLIB_cleanup_delay] call CBA_fnc_waitAndExecute;
