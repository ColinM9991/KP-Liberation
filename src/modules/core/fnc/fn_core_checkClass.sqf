/*
    File: fn_core_checkClass.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks whether a class name exists in CfgVehicles with the loaded mods. Missing classes are logged on the server.

    Parameter(s):
        _classname - Vehicle class name [STRING, defaults to ""]

    Returns:
        Whether the class exists [BOOL]
*/

params [
    ["_classname", "", [""]]
];

if (_classname isEqualTo "") exitWith {
    ["Empty string given", "ERROR"] call KPLIB_fnc_core_log;
    false
};

if (isClass (configFile >> "CfgVehicles" >> _classname)) exitWith {true};

if (isServer) then {
    [format ["%1 not found in CfgVehicles", _classname], "PRESETS"] call KPLIB_fnc_core_log;
};

false
