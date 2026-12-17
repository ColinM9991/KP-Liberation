/*
    File: fn_logistics_getMobileRespawns.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the mobile respawn vehicles players can deploy at, sorted from west to east. A vehicle
        counts when it stands still on land away from the start base.

    Parameter(s):
        None

    Returns:
        Mobile respawn vehicles [ARRAY]
*/

#include "..\defines.hpp"

private _vehicles = vehicles select {
    typeOf _x in [KPLIB_b_mobileRespawn, KPLIB_b_potato01]
    && {[_x] call KPLIB_fnc_logistics_isMobileRespawn}
};

private _order = [];

{
    _order pushBack [(getPosATL _x) select 0, _forEachIndex];
} forEach _vehicles;

_order sort true;

_order apply {_vehicles select (_x select 1)}
