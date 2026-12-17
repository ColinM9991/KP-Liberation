/*
    File: fn_logistics_isMobileRespawn.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-17
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks whether a mobile respawn vehicle is available for deployment.

    Parameter(s):
        _vehicle - Vehicle to check [OBJECT, defaults to objNull]

    Returns:
        True if the vehicle is a valid deployment point [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_vehicle", objNull, [objNull]]
];

alive _vehicle
&& {_vehicle distance2D startbase > STARTBASE_RADIUS}
&& {abs speed _vehicle < MOBILE_RESPAWN_MAX_SPEED}
&& {isTouchingGround _vehicle || {(getPos _vehicle) select 2 < MOBILE_RESPAWN_MAX_HEIGHT}}
&& {!surfaceIsWater getPosATL _vehicle}
