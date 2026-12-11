/*
    File: fn_resources_changeProduction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_resources_event_productionChangeRequested handler. Changes what a production site produces and restarts its timer,
        after the server validated that the site has the facility for it.

    Parameter(s):
        _sector   - Sector marker of the production site [STRING, defaults to ""]
        _resource - 0 for supplies, 1 for ammo, 2 for fuel [NUMBER, defaults to -1]
        _player   - Requesting player [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]],
    ["_resource", -1, [0]],
    ["_player", objNull, [objNull]]
];

if (isNull _player || {!(_resource in [0, 1, 2])}) exitWith {};

private _production = +PGVAR(production, []);
private _index = _production findIf {(_x select PRODUCTION_SECTOR) == _sector};

if (_index == -1) exitWith {};

private _site = _production select _index;

if !(_site select (PRODUCTION_FACILITIES + _resource)) exitWith {
    [localize "STR_PRODUCTION_FACFALSE"] remoteExec ["hint", _player];
};

_site set [PRODUCTION_RESOURCE, _resource];
_site set [PRODUCTION_TIMER, KPLIB_production_interval];

[_production] call KPLIB_fnc_resources_setProduction;
