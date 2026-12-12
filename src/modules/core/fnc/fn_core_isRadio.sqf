/*
    File: fn_core_isRadio.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks whether a class name is a TFAR or ACRE radio. Always false when neither mod is loaded.

    Parameter(s):
        _class - Item class name [STRING, defaults to ""]

    Returns:
        Whether the class is a radio [BOOL]
*/

params [
    ["_class", "", [""]]
];

if (_class isEqualTo "") exitWith {
    ["Empty string given", "ERROR"] call KPLIB_fnc_core_log;
    false
};

if (isClass (configFile >> "CfgPatches" >> "tfar_core") || {isClass (configFile >> "CfgPatches" >> "task_force_radio")}) exitWith {
    _class call TFAR_fnc_isRadio
};

if (isClass (configFile >> "CfgPatches" >> "acre_api")) exitWith {
    [_class] call acre_api_fnc_isRadio
};

false
