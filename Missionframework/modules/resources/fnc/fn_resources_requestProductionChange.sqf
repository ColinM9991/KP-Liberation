/*
    File: fn_resources_requestProductionChange.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Asks the server to make the production site selected in the production dialog produce the
        resource chosen there.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay PRODUCTION_IDD;
private _production = [] call KPLIB_fnc_resources_getProduction;
private _index = lbCurSel (_display displayCtrl PRODUCTION_IDC_LIST);

if (_index < 0 || {_index >= count _production}) exitWith {};

private _sector = (_production select _index) select PRODUCTION_SECTOR;
private _resource = _display getVariable ["KPLIB_resources_choice", 0];

["KPLIB_resources_event_productionChangeRequested", [_sector, _resource, player]] call CBA_fnc_serverEvent;
