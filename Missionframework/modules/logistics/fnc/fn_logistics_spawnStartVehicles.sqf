/*
    File: fn_logistics_spawnStartVehicles.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns the start vehicles, such as boats and little birds, at the start base. Each entry of
        START_VEHICLES in defines.hpp holds the variable name prefix of the placeholder objects and
        the classname to spawn on them: the placeholders littlebird_0, littlebird_1 and so on each
        get a KPLIB_b_addHeli. Add or remove an entry there to change the start vehicles.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

{
    _x params ["_prefix", "_class"];

    private _index = 0;
    private _placeholder = missionNamespace getVariable [format ["%1%2", _prefix, _index], objNull];

    while {!isNull _placeholder} do {
        private _vehicle = [_class, _placeholder] call KPLIB_fnc_logistics_placeVehicle;
        [_vehicle] call KPLIB_fnc_core_clearCargo;
        _vehicle setVariable ["KPLIB_preplaced", true, true];
        [_vehicle] call KPLIB_fnc_core_addObjectInit;

        _index = _index + 1;
        _placeholder = missionNamespace getVariable [format ["%1%2", _prefix, _index], objNull];
    };
} forEach START_VEHICLES;
