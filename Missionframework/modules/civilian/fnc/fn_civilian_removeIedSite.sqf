/*
    File: fn_civilian_removeIedSite.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Takes a spent or expired IED site off the list and clears what is left of it after a while.

    Parameter(s):
        _site - Site [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_site", locationNull, [locationNull]]
];

private _objects = (_site getVariable ["objects", []]) select {!isNull _x && {!(_x isKindOf "Man") || {!alive _x}}};

{
    _x setVariable ["KPLIB_civilian_iedProp", false, true];
} forEach _objects;

{
    deleteVehicle _x;
} forEach ((_site getVariable ["mines", []]) select {mineActive _x});

[{
    {
        deleteVehicle _x;
    } forEach (_this select {!isNull _x});
}, _objects, IED_CLEANUP_DELAY] call CBA_fnc_waitAndExecute;

GVAR(iedSites) deleteAt (GVAR(iedSites) find _site);
_site call CBA_fnc_deleteNamespace;
