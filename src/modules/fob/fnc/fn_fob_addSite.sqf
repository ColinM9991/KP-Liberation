/*
    File: fn_fob_addSite.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the namespace the attack state machine uses to track a FOB.

    Parameter(s):
        _position - Position of the FOB [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

private _site = [] call CBA_fnc_createNamespace;
_site setVariable ["KPLIB_fob_position", _position];

GVAR(sites) pushBack _site;
