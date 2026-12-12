/*
    File: fn_fob_startFirstFob.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives a fresh campaign its first FOB: prebuilt at a random spawn point that is far enough from
        every sector, or as a FOB box or truck at the start base.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (PGVAR(fobs, []) isNotEqualTo []) exitWith {};

if (!KPLIB_param_firstFobBuilt) exitWith {
    [] call KPLIB_fnc_fob_spawnBox;
};

private _places = KPLIB_sectors_spawn select {
    private _place = markerPos _x;

    (KPLIB_sectors_all findIf {(markerPos _x) distance2D _place < FIRST_FOB_SECTOR_DISTANCE}) isEqualTo -1
};

[markerPos (selectRandom _places), true] call KPLIB_fnc_fob_create;
