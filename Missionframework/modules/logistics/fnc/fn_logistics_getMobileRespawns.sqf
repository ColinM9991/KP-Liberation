/*
    File: fn_logistics_getMobileRespawns.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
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
    && {alive _x}
    && {_x distance2D startbase > STARTBASE_RADIUS}
    && {abs (speed _x) < MOBILE_RESPAWN_MAX_SPEED}
    && {isTouchingGround _x || {(getPos _x) select 2 < MOBILE_RESPAWN_MAX_HEIGHT}}
    && {!surfaceIsWater (getPosATL _x)}
};

private _order = [];

{
    _order pushBack [(getPosATL _x) select 0, _forEachIndex];
} forEach _vehicles;

_order sort true;

_order apply {_vehicles select (_x select 1)}
