/*
    File: fn_logistics_consumeFuel.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Drains fuel from the vehicles the local player has used, on the machine where each one is local
        and while its engine runs, at the rate set in the config for idling, driving and driving near
        top speed.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _vehicles = GVAR(fuelVehicles) select {alive _x};

SVAR(fuelVehicles, _vehicles);

{
    private _speed = speed _x;
    private _minutesPerTank = switch (true) do {
        case (_speed <= FUEL_MOVING_SPEED): {KPLIB_fuel_neutral};
        case (_speed > FUEL_MAX_SPEED_RATIO * getNumber (configOf _x >> "maxSpeed")): {KPLIB_fuel_max};
        default {KPLIB_fuel_normal};
    };

    _x setFuel (fuel _x - 1 / (_minutesPerTank * 60));
} forEach (_vehicles select {local _x && {isEngineOn _x}});
