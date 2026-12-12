/*
    File: fn_logistics_requestConvoyChange.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Asks the server for a change to the logistic convoys. Called by the buttons of the logistic
        convoy dialog for the selected convoy.

    Parameter(s):
        _change - "add", "remove", "buy", "sell", "save" or "abort" [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_change", "", [""]]
];

private _display = findDisplay CONVOYS_IDD;
private _index = lnbCurSelRow (_display displayCtrl CONVOYS_IDC_LIST);

if (_change == "add") exitWith {
    ["KPLIB_logistics_event_convoyAddRequested", []] call CBA_fnc_serverEvent;
};

if (_index < 0) exitWith {};

switch (_change) do {
    case "remove": {
        ["KPLIB_logistics_event_convoyRemoveRequested", [_index]] call CBA_fnc_serverEvent;
    };
    case "buy": {
        ["KPLIB_logistics_event_truckBuyRequested", [_index, player]] call CBA_fnc_serverEvent;
    };
    case "sell": {
        ["KPLIB_logistics_event_truckSellRequested", [_index, player]] call CBA_fnc_serverEvent;
    };
    case "abort": {
        ["KPLIB_logistics_event_convoyAbortRequested", [_index, player]] call CBA_fnc_serverEvent;
    };
    case "save": {
        private _destinations = GVAR(convoyDestinations);
        private _destinationA = [_destinations, lbCurSel (_display displayCtrl CONVOYS_IDC_COMBO_A), []] call KPLIB_fnc_core_selectOrDefault;
        private _destinationB = [_destinations, lbCurSel (_display displayCtrl CONVOYS_IDC_COMBO_B), []] call KPLIB_fnc_core_selectOrDefault;

        if (_destinationA isEqualTo [] || {_destinationB isEqualTo []}) exitWith {
            hint localize "STR_LOGISTIC_SAVE_ERROR";
        };

        private _readCargo = {
            _this apply {parseNumber ctrlText (_display displayCtrl _x)}
        };

        ["KPLIB_logistics_event_routeSaveRequested", [
            _index,
            _destinationA select 1,
            CONVOYS_IDCS_CARGO_A call _readCargo,
            _destinationB select 1,
            CONVOYS_IDCS_CARGO_B call _readCargo,
            player
        ]] call CBA_fnc_serverEvent;
    };
};
