/*
    File: fn_command_handlePlacedZeusObject.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives a unit, vehicle or resource crate placed through Zeus the same setup as one spawned by the mission.
        Buildings and other objects are left alone.

    Parameter(s):
        _object - Placed object [OBJECT, defaults to objNull]

    Returns:
        True if the object was set up [BOOL]
*/

params [
    ["_object", objNull, [objNull]]
];

["KPLIB_fob_event_objectPlaced", [_object]] call CBA_fnc_serverEvent;

private _isVehicle = _object in vehicles;
private _isCrate = (typeOf _object) in KPLIB_crates;

if !(_isVehicle || {_isCrate} || {_object in allUnits}) exitWith {false};

if (_isVehicle) then {
    [_object] call KPLIB_fnc_core_clearCargo;

    {
        [_x] call KPLIB_fnc_core_addObjectInit;
    } forEach (crew _object);
};

if (_isCrate) then {
    _object setMass 500;
    _object setVariable ["KPLIB_crate_value", 100, true];
    [_object, true] call KPLIB_fnc_core_clearCargo;

    if (KPLIB_ace) then {
        [_object, true, [0, 1.5, 0], 0] remoteExec ["ace_dragging_fnc_setCarryable"];
    };
};

[_object] call KPLIB_fnc_core_addObjectInit;

true
