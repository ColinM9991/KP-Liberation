/*
    File: fn_fob_remove.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes a FOB from the registry together with its terrain clearance and any attack on it. The objects of the FOB stay.

    Parameter(s):
        _position - Position of the FOB [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

private _fobs = PGVAR(fobs, []) select {_x isNotEqualTo _position};
private _attacks = PGVAR(attacks, []) select {(_x select 0) isNotEqualTo _position};

PSVAR(fobs, _fobs);
PSVAR(attacks, _attacks);
["KPLIB_fob_event_fobsChanged", [_fobs]] call CBA_fnc_globalEvent;
["KPLIB_fob_event_attacksChanged", [_attacks]] call CBA_fnc_globalEvent;

private _sites = GVAR(sites);
private _siteIndex = _sites findIf {SITE_POSITION(_x) isEqualTo _position};

if (_siteIndex isNotEqualTo -1) then {
    (_sites deleteAt _siteIndex) call CBA_fnc_deleteNamespace;
};

GVAR(clearances) deleteAt _position;

["KPLIB_fob_event_removed", [_position]] call CBA_fnc_localEvent;
