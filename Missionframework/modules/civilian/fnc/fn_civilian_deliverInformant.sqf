/*
    File: fn_civilian_deliverInformant.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Settles an informant who reached a FOB: he sits down there, and once he has, the players get
        their reputation and intel and, with some luck, the position of an enemy officer.

    Parameter(s):
        _unit - Informant [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]]
];

["KPLIB_core_event_captiveSeated", [_unit, KPLIB_side_player]] call CBA_fnc_globalEvent;

[{
    if (!alive _this) exitWith {
        deleteMarker INFORMANT_MARKER;
        ["KPLIB_core_event_notificationRequested", ["lib_civ_informant_death", []]] call CBA_fnc_globalEvent;
    };

    deleteMarker INFORMANT_MARKER;

    [INFORMANT_REPUTATION_GAIN] call KPLIB_fnc_civilian_changeReputation;

    ["KPLIB_civilian_event_informantDelivered", [KPLIB_civinfo_intel]] call CBA_fnc_localEvent;
    ["KPLIB_core_event_notificationRequested", ["lib_civ_informant_success", []]] call CBA_fnc_globalEvent;

    [{
        if ((random 100) <= KPLIB_civinfo_task_chance) then {
            [] call KPLIB_fnc_civilian_startHvtTask;
        };
    }, [], INFORMANT_TASK_DELAY] call CBA_fnc_waitAndExecute;

    [{
        deleteVehicle _this;
    }, _this, INFORMANT_CLEANUP_DELAY] call CBA_fnc_waitAndExecute;
}, _unit, INFORMANT_SETTLE_DELAY] call CBA_fnc_waitAndExecute;
