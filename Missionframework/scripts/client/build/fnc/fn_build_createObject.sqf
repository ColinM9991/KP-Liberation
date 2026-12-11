/*
    File: fn_build_createObject.sqf
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2026-01-22
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT
    
    Description:
        No description added yet.
    
    Parameter(s):
        _localVariable - Description [DATATYPE, defaults to DEFAULTVALUE]
    
    Returns:
        Function reached the end [BOOL]
*/

params [
    ["_className", "", ["", []]],
	["_supplyCost", 0, [0]],
	["_ammoCost", 0, [0]],
	["_fuelCost", 0, [0]]
];

if (_className isEqualTo "" || {_className isEqualTo []}) exitWith {objNull};

private _previewClassName = if (_className isEqualType []) then [{_className select 0}, {_className}];

private _object = createVehicleLocal [_previewClassName, zeroPos, [], 0, "NONE"];
_object enableSimulation false;
_object setVariable ["KPLIB_build_className", _className];
_object setVariable ["KPLIB_buildPrice", [_supplyCost, _ammoCost, _fuelCost]];
_object setVariable ["KPLIB_build_validPlacement", false];

player disableCollisionWith _object;
_object