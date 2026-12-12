/*
    File: fn_enemy_revealInstallation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Notes that the players know of the installation of a sector and tells the other modules.

    Parameter(s):
        _sector - Sector the installation belongs to [STRING, defaults to ""]

    Returns:
        Nothing
*/

params [
    ["_sector", "", [""]]
];

private _installations = [] call KPLIB_fnc_enemy_getInstallations;
private _index = _installations findIf {(_x select 1) isEqualTo _sector};

if (_index isEqualTo -1) exitWith {};

(_installations select _index) params ["_kind", "", "_position", "_isRevealed", "_profile"];

if (_isRevealed) exitWith {};

([_profile, "data", createHashMap] call KPLIB_fnc_profile_get) set ["isRevealed", true];

["KPLIB_enemy_event_installationRevealed", [_kind, _sector, _position]] call CBA_fnc_localEvent;
