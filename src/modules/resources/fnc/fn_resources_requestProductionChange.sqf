/*
    File: fn_resources_requestProductionChange.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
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
private _list = _display displayCtrl PRODUCTION_IDC_LIST;
private _row = lnbCurSelRow _list;

if (_row < 0) exitWith {};

private _sector = _list lnbData [_row, 0];
private _resource = _display getVariable ["KPLIB_resources_choice", 0];

["KPLIB_resources_event_productionChangeRequested", [_sector, _resource, player]] call CBA_fnc_serverEvent;
