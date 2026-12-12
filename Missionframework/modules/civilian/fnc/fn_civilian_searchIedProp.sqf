/*
    File: fn_civilian_searchIedProp.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_civilian_event_iedSearchRequested handler on the server. Searches a suspicious object next to a road and disarms it when it is a device.

    Parameter(s):
        _object - Object that was searched [OBJECT, defaults to objNull]
        _player - Player who searched it [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]],
    ["_player", objNull, [objNull]]
];

if (!alive _object || {!(_object getVariable ["KPLIB_civilian_iedProp", false])} || {(_player distance _object) > IED_SEARCH_RANGE * 3}) exitWith {};

_object setVariable ["KPLIB_civilian_iedProp", false, true];

private _site = _object getVariable ["KPLIB_civilian_iedSite", locationNull];

if (isNull _site) exitWith {
    ["KPLIB_civilian_event_message", ["STR_IED_NOTHING", []], _player] call CBA_fnc_targetEvent;
};

private _charges = _site getVariable ["charges", []];

_charges deleteAt (_charges find _object);

if (_charges isEqualTo []) then {
    [_site] call KPLIB_fnc_civilian_clearIedSite;
};

["KPLIB_civilian_event_message", ["STR_IED_DISARMED", []], _player] call CBA_fnc_targetEvent;
