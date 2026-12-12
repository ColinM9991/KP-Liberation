/*
    File: fn_command_refreshGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Fills the garrison dialog with the sector's garrison and the AI that can join it.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay GARRISON_IDD;

if (isNull _display) exitWith {};

private _marker = player getVariable ["KPLIB_command_garrisonSector", ""];

if (_marker isEqualTo "") exitWith {
    closeDialog 0;
};

([_marker] call KPLIB_fnc_campaign_getPlayerGarrison) params ["_infantry", "_vehicles"];

private _vehicleNames = _vehicles apply {getText (configFile >> "CfgVehicles" >> _x >> "displayName")};

(_display displayCtrl GARRISON_SECTOR_IDC) ctrlSetText markerText _marker;
(_display displayCtrl GARRISON_INFO_IDC) ctrlSetStructuredText parseText format [
    localize "STR_GARRISON_INFO",
    count _infantry,
    GARRISON_MAX_INFANTRY,
    count _vehicles,
    GARRISON_MAX_VEHICLES,
    [localize "STR_GARRISON_NO_VEHICLES", _vehicleNames joinString ", "] select (_vehicleNames isNotEqualTo [])
];

private _list = _display displayCtrl GARRISON_LIST_IDC;
private _candidates = [player] call KPLIB_fnc_command_getGarrisonCandidates;

lbClear _list;

{
    _x params ["_label", "_group"];

    private _index = _list lbAdd _label;
    _list lbSetData [_index, [netId _group, ""] select (isNull _group)];
} forEach _candidates;

if (_candidates isNotEqualTo []) then {
    _list lbSetCurSel 0;
};

(_display displayCtrl GARRISON_ASSIGN_IDC) ctrlEnable (_candidates isNotEqualTo []);
(_display displayCtrl GARRISON_RELEASE_IDC) ctrlEnable (_infantry isNotEqualTo [] || {_vehicles isNotEqualTo []});
