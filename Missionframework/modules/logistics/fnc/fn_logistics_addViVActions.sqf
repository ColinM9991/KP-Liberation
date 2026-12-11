/*
    File: fn_logistics_addViVActions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds the actions to load an object into a nearby vehicle as vehicle in vehicle cargo and to
        unload it again.

    Parameter(s):
        _object - Object that can be transported [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]]
];

if (isNull _object) exitWith {};

{
    _x params ["_color", "_title", "_code", "_condition"];

    _object addAction [
        format ["<t color='%1'>%2</t>", _color, localize _title],
        _code,
        nil,
        VIV_ACTION_PRIORITY,
        false,
        true,
        "",
        _condition,
        VIV_ACTION_RADIUS
    ];
} forEach [
    [
        "#FFFF00",
        "STR_ACTION_LOAD_VIV",
        {
            params ["_target"];

            ([_target] call KPLIB_fnc_logistics_getNearestViVTransport) setVehicleCargo _target;
        },
        "isNull objectParent player && {!isNull ([_target] call KPLIB_fnc_logistics_getNearestViVTransport)}"
    ],
    [
        "#FF0000",
        "STR_ACTION_NOTRANSPORT_VIV",
        {},
        "isNull objectParent player && {isNull ([_target] call KPLIB_fnc_logistics_getNearestViVTransport)} && {isNull isVehicleCargo _target}"
    ],
    [
        "#FFFF00",
        "STR_ACTION_UNLOAD_VIV",
        {
            params ["_target"];

            objNull setVehicleCargo _target;
        },
        "isNull objectParent player && {!isNull isVehicleCargo _target}"
    ]
];
