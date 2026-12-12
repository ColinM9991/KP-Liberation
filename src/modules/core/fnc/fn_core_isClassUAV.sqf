/*
    File: fn_core_isClassUAV.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks whether a vehicle class is a UAV.

    Parameter(s):
        _class - Vehicle class name [STRING, defaults to ""]

    Returns:
        Whether the class is a UAV [BOOL]
*/

params [
    ["_class", "", [""]]
];

if (_class isEqualTo "") exitWith {
    ["Empty string given", "ERROR"] call KPLIB_fnc_core_log;
    false
};

(getNumber (configFile >> "CfgVehicles" >> _class >> "isUav")) isEqualTo 1
