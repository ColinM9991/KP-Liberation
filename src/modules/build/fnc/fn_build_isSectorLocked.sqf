/*
    File: fn_build_isSectorLocked.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2022-07-28
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks which sector unlocks a vehicle and whether the player side holds it.

    Parameter(s):
        _className - Class name or squad [STRING or ARRAY, defaults to ""]

    Returns:
        Sector marker and lock status [ARRAY]
*/

params [
    ["_className", "", ["", []]]
];

if (_className isEqualType []) exitWith {["", false]};

private _unlocks = [] call KPLIB_fnc_campaign_getVehicleUnlocks;
private _index = (["vehicleUnlocks", _unlocks] call KPLIB_fnc_core_indexList) getOrDefault [_className, -1];

if (_index isEqualTo -1) exitWith {["", false]};

([_unlocks, _index, []] call KPLIB_fnc_core_selectOrDefault) params ["", "_sector"];

[_sector, !([_sector] call KPLIB_fnc_campaign_isPlayerSector)]
