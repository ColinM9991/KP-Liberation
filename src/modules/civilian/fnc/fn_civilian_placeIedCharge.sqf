/*
    File: fn_civilian_placeIedCharge.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Places one charge of an IED site: a buried mine for a pressure plate, or a disguised device for a triggerman.

    Parameter(s):
        _site - Site [LOCATION, defaults to locationNull]
        _position - Position [ARRAY, defaults to [0, 0, 0]]
        _trigger - "pressure" or "command" [STRING, defaults to "pressure"]

    Returns:
        Charge [OBJECT]
*/

#include "..\defines.hpp"

params [
    ["_site", locationNull, [locationNull]],
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_trigger", "pressure", [""]]
];

private _charge = objNull;

if (_trigger isEqualTo "pressure") then {
    _charge = createMine [selectRandom IED_CLASSES, _position, [], 0];
    _charge setDir (random 360);
    _charge setVariable ["KPLIB_civilian_iedSite", _site];
    KPLIB_side_enemy revealMine _charge;
    KPLIB_side_resistance revealMine _charge;
    _charge addEventHandler ["Explode", {
        params ["_mine", "_position"];

        private _site = _mine getVariable ["KPLIB_civilian_iedSite", locationNull];

        if (isNull _site) exitWith {};

        private _mines = _site getVariable ["mines", []];

        _mines deleteAt (_mines find _mine);
        [_site, ASLToAGL _position] call KPLIB_fnc_civilian_handleIedBlast;
    }];
    (_site getVariable "mines") pushBack _charge;
} else {
    _charge = createVehicle [selectRandom IED_DISGUISE_CLASSES, _position, [], 0, "CAN_COLLIDE"];
    _charge setDir (random 360);
    _charge setVariable ["KPLIB_civilian_iedProp", true, true];
    _charge setVariable ["KPLIB_civilian_iedSite", _site];
    ["KPLIB_civilian_event_iedArmed", [_charge], _charge] call CBA_fnc_globalEventJIP;
    (_site getVariable "charges") pushBack _charge;
};

(_site getVariable "objects") pushBack _charge;

_charge
