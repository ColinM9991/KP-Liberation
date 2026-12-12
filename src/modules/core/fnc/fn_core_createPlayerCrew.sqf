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

if (side _group isEqualTo KPLIB_side_player) exitWith {
    _group setBehaviour "SAFE";

    _group
};

{
    deleteVehicle _x;
} forEach units _group;

_group = createGroup [KPLIB_side_player, true];

private _classes = [];
_classes resize [CREW_SIZE, KPLIB_b_crewUnit];

[_vehicle, _group, _classes, {
    params ["_group"];

    _group setBehaviour "SAFE";
}] call KPLIB_fnc_core_spawnCrew;

_group
