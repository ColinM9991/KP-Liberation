/*
    File: fn_enemy_destroyInstallation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Runs when an installation is wiped out: leaves its remains for a while, weakens the enemy and tells the other modules.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _sector = _data getOrDefault ["sector", ""];

(GVAR(installationObjects) getOrDefault [_sector, [objNull, []]]) params ["", "_objects"];

[{
    {
        deleteVehicle _x;
    } forEach _this;
}, _objects, INSTALLATION_CLEANUP_DELAY] call CBA_fnc_waitAndExecute;

_data set ["isAbandoned", true];
GVAR(installationObjects) deleteAt _sector;
GVAR(mortarTimes) deleteAt _sector;

[-INSTALLATION_READINESS_LOSS] call KPLIB_fnc_enemy_addReadiness;

["KPLIB_enemy_event_installationDestroyed", [
    _data getOrDefault ["kind", ""],
    _sector,
    [_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get
]] call CBA_fnc_localEvent;
