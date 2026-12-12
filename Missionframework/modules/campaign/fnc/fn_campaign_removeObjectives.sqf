/*
    File: fn_campaign_removeObjectives.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes the open objectives of a sector and their markers. Vehicles the players took are kept.

    Parameter(s):
        _sector - Sector [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

params [
    ["_sector", locationNull, [locationNull]]
];

{
    (_x getVariable ["KPLIB_campaign_objectiveData", ["", ""]]) params ["", "_area"];

    deleteMarker _area;

    if !(_x getVariable ["KPLIB_captured", false]) then {
        deleteVehicleCrew _x;
        deleteVehicle _x;
    };
} forEach ((_sector getVariable ["KPLIB_campaign_objectives", []]) select {!isNull _x});

_sector setVariable ["KPLIB_campaign_objectives", []];
