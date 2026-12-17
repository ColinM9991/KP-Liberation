/*
    File: fn_resources_handleObjectRemoved.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Recalculates the FOB resources when a storage area, crate, aircraft slot or FOB upgrade building is destroyed or removed.

    Parameter(s):
        _object - Destroyed or deleted object [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_object", objNull, [objNull]]
];

private _type = typeOf _object;

if (_type in KPLIB_storageBuildings || {_type in KPLIB_upgradeBuildings} || {_type in KPLIB_crates}) then {
    [getPosATL _object] call KPLIB_fnc_resources_requestUpdate;
};
