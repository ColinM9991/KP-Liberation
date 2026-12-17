/*
    File: fn_build_beginFob.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-17
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the FOB placement editor for the player granted the reservation.

    Parameter(s):
        _owner - Player who requested placement [OBJECT, defaults to objNull]
        _source - FOB box or truck [OBJECT, defaults to objNull]
        _id - Placement ID [NUMBER, defaults to -1]

    Returns:
        Nothing
*/

params [
    ["_owner", objNull, [objNull]],
    ["_source", objNull, [objNull]],
    ["_id", -1, [0]]
];

private _reservation = [_owner, _id];

if (player isNotEqualTo _owner || {!alive _owner} || {!alive _source} || {[] call KPLIB_fnc_build_isBuilding}) exitWith {
    ["KPLIB_fob_event_placementEnded", _reservation] call CBA_fnc_serverEvent;
};

["KPLIB_build_event_ended", {
    [_thisType, _thisId] call CBA_fnc_removeEventHandler;

    if (!_this) then {
        ["KPLIB_fob_event_placementEnded", _thisArgs] call CBA_fnc_serverEvent;
    };
}, _reservation] call CBA_fnc_addEventHandlerArgs;

[KPLIB_b_fobBuilding, getPosATL _owner, KPLIB_range_fob, "KPLIB_build_event_fobCreated", _id] call KPLIB_fnc_build_beginSingle;
