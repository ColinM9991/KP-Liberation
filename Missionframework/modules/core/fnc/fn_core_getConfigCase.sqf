/*
    File: fn_core_getConfigCase.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns a vehicle class name spelled as in the game config, so it compares equal to typeOf.

    Parameter(s):
        _class - Class name in any case [STRING, defaults to ""]

    Returns:
        Class name in config case, the given name when the class does not exist [STRING]
*/

params [
    ["_class", "", [""]]
];

private _name = configName (configFile >> "CfgVehicles" >> _class);

[_name, _class] select (_name isEqualTo "")
