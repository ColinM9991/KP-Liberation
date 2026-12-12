/*
    File: fn_logistics_placeVehicle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns a vehicle on a placeholder object of the start base. The vehicle is frozen while it is
        placed and released a moment later.

    Parameter(s):
        _class         - Classname of the vehicle [STRING, defaults to ""]
        _placeholder   - Object that marks the position and direction [OBJECT, defaults to objNull]

    Returns:
        Spawned vehicle [OBJECT]
*/

#include "..\defines.hpp"

params [
    ["_class", "", [""]],
    ["_placeholder", objNull, [objNull]]
];

private _position = getPosATL _placeholder;
private _vehicle = createVehicle [_class, _position vectorAdd [0, 0, PLACEMENT_HEIGHT], [], 0, "CAN_COLLIDE"];
_vehicle enableSimulationGlobal false;
_vehicle allowDamage false;
_vehicle setDir (getDir _placeholder);
_vehicle setPosATL _position;

[{
    _this enableSimulationGlobal true;
    _this setDamage 0;
    _this allowDamage true;
}, _vehicle, PLACEMENT_SETTLE_DELAY] call CBA_fnc_waitAndExecute;

_vehicle
