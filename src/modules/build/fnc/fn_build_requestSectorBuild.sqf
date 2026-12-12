/*
    File: fn_build_requestSectorBuild.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Action of a player near a production sector: asks the server for a production facility, or starts the build mode for the sector storage.

    Parameter(s):
        _target - Object the action is attached to [OBJECT]
        _caller - Unit which used the action [OBJECT]
        _actionId - ID of the action [NUMBER]
        _arguments - Action arguments, the facility type or the storage classname first [ARRAY]

    Returns:
        Nothing
*/

params ["", "", "", ["_arguments", [], [[]]]];

_arguments params [["_structure", "", [""]]];

if (_structure isNotEqualTo KPLIB_b_smallStorage) exitWith {
    private _sector = (player getVariable ["KPLIB_nearProd", []]) param [1, ""];

    ["KPLIB_resources_event_facilityRequested", [_sector, _structure, player]] call CBA_fnc_serverEvent;
};

["KPLIB_build_event_sectorStorageRequested", markerPos ([100] call KPLIB_fnc_campaign_getNearestSector)] call CBA_fnc_localEvent;
