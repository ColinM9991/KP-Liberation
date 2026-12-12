/*
    File: fn_intel_takeDocument.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_intel_event_documentTaken handler on the server. Turns a picked up intel document into intel.

    Parameter(s):
        _document - Intel document [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_document", objNull, [objNull]]
];

if (isNull _document) exitWith {};

if (_document getVariable ["KPLIB_intel_courierDocument", false]) exitWith {
    deleteVehicle _document;
    [] call KPLIB_fnc_intel_rewardCourier;
};

deleteVehicle _document;

[floor (DOCUMENT_YIELD + random DOCUMENT_YIELD)] call KPLIB_fnc_intel_addIntel;

["KPLIB_core_event_notificationRequested", ["lib_intel_document", []]] call CBA_fnc_globalEvent;
