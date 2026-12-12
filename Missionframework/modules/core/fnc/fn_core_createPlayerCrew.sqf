/*
    File: fn_core_createPlayerCrew.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the crew of a vehicle. When the crew from the vehicle config is not on the player side,
        it is replaced by crew units from the player preset.

    Parameter(s):
        _vehicle - Vehicle to crew [OBJECT, defaults to objNull]

    Returns:
        Crew group [GROUP]
*/

#include "..\defines.hpp"

params [
    ["_vehicle", objNull, [objNull]]
];

private _group = createVehicleCrew _vehicle;

if (side _group isNotEqualTo KPLIB_side_player) then {
    {
        deleteVehicle _x;
    } forEach units _group;

    _group = createGroup [KPLIB_side_player, true];

    for "_i" from 1 to CREW_SIZE do {
        [KPLIB_b_crewUnit, getPosATL _vehicle, _group] call KPLIB_fnc_core_createManagedUnit;
    };

    (units _group) params [["_driver", objNull], ["_gunner", objNull], ["_commander", objNull]];
    _driver moveInDriver _vehicle;
    _gunner moveInGunner _vehicle;
    _commander moveInCommander _vehicle;

    {
        if (isNull objectParent _x) then {
            deleteVehicle _x;
        };
    } forEach units _group;
};

_group setBehaviour "SAFE";

_group
