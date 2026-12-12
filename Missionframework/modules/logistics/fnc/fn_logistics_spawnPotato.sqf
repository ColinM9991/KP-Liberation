/*
    File: fn_logistics_spawnPotato.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns a new Potato 01 at the start base.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _potato = [KPLIB_b_potato01, huronspawn] call KPLIB_fnc_logistics_placeVehicle;

[_potato] call KPLIB_fnc_core_addObjectInit;
[_potato] call KPLIB_fnc_logistics_registerPotato;
