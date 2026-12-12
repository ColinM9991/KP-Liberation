/*
    File: fn_canBuildItem.sqf
    Author: ColinM https://github.com/ColinM9991/KP-Liberation
    Date: 2022-07-28
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Can the item be built.

    Parameter(s):

    Returns:
        Boolean
*/

(_this call KPLIB_fnc_build_getBlockReason) isEqualTo ""
