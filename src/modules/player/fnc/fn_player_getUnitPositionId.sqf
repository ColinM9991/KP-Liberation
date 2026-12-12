/*
    File: fn_player_getUnitPositionId.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the number of a unit within its group, as shown in the command bar.

    Parameter(s):
        _unit - Unit to get the number of [OBJECT, defaults to objNull]

    Returns:
        Position number [NUMBER]
*/

params [
    ["_unit", objNull, [objNull]]
];

private _variableName = vehicleVarName _unit;
_unit setVehicleVarName "";
private _text = str _unit;
_unit setVehicleVarName _variableName;

parseNumber (_text select [(_text find ":") + 1])
