/*
    File: fn_civilian_detonateIed.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets off a charge of an IED site.

    Parameter(s):
        _site - Site [LOCATION, defaults to locationNull]
        _charge - Charge or bomber [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_site", locationNull, [locationNull]],
    ["_charge", objNull, [objNull]]
];

if (isNull _charge) exitWith {};

private _position = getPosATL _charge;
private _ammo = switch (true) do {
    case (_charge isKindOf "Man"): {IED_BOMBER_AMMO};
    case (_charge isKindOf "Car"): {IED_VBIED_AMMO};
    default {IED_COMMAND_AMMO};
};

(_site getVariable ["charges", []]) deleteAt ((_site getVariable ["charges", []]) find _charge);

[_position] call KPLIB_fnc_civilian_protectBlastBuildings;

if (_charge isKindOf "Man") then {
    _charge setDamage 1;
} else {
    deleteVehicle _charge;
};

private _blast = createVehicle [_ammo, _position, [], 0, "CAN_COLLIDE"];

triggerAmmo _blast;

[_site, _position] call KPLIB_fnc_civilian_handleIedBlast;
