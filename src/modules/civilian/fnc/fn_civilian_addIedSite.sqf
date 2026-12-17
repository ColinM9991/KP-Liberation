/*
    File: fn_civilian_addIedSite.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds an IED site to the list the server keeps. It only becomes objects in the world once players come close.

    Parameter(s):
        _position - Position of the main charge [ARRAY, defaults to [0, 0, 0]]
        _trigger - "pressure" or "command" [STRING, defaults to "pressure"]
        _variant - "single", "chain", "secondary", "vbied" or "bomber" [STRING, defaults to "single"]
        _side - Side that planted it [SIDE, defaults to sideUnknown]
        _expiresAt - Mission time it is given up at, -1 to keep it [NUMBER, defaults to -1]

    Returns:
        Site, locationNull when it was not added [LOCATION]
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_trigger", "pressure", [""]],
    ["_variant", "single", [""]],
    ["_side", sideUnknown, [sideUnknown]],
    ["_expiresAt", -1, [0]]
];

if (
    count GVAR(iedSites) >= IED_MAX_SITES
    || {(GVAR(iedSites) findIf {((_x getVariable ["position", [0, 0, 0]]) distance2D _position) < IED_SITE_SPACING}) > -1}
    || {({((_x getVariable ["position", [0, 0, 0]]) distance2D _position) < KPLIB_param_iedAreaRadius} count GVAR(iedSites)) >= KPLIB_param_iedAreaLimit}
) exitWith {locationNull};

private _site = [] call CBA_fnc_createNamespace;

_site setVariable ["position", _position];
_site setVariable ["trigger", _trigger];
_site setVariable ["variant", _variant];
_site setVariable ["side", _side];
_site setVariable ["expiresAt", _expiresAt];
_site setVariable ["town", [_position] call KPLIB_fnc_civilian_getTown];
_site setVariable ["isSpent", false];
_site setVariable ["objects", []];

GVAR(iedSites) pushBack _site;

if (isNil {GVAR(iedMachine)}) then {
    SVAR(iedMachine, [] call KPLIB_fnc_civilian_createIedMachine);
};

_site
