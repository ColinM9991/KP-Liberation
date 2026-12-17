/*
    File: fn_build_beginSingle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-01-24
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the build menu for a single FOB or sector storage placement.

    Parameter(s):
        _className - Building class [STRING, defaults to ""]
        _pos - Centre of the build area [ARRAY, defaults to the player position]
        _radius - Build radius [NUMBER, defaults to KPLIB_range_fob]
        _eventName - Event raised when the building is placed [STRING, defaults to ""]
        _eventArgs - FOB placement ID or an empty array for sector storage [NUMBER or ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"
#include "..\ui\defines.hpp"

params [
    ["_className", "", [""]],
    ["_pos", getPosATL player, [[]]],
    ["_radius", KPLIB_range_fob, [0]],
    ["_eventName", "", [""]],
    ["_eventArgs", [], [[], 0]]
];

private _displayLoadedEventId = ["KPLIB_build_event_displayLoaded", {
    private _display = _this;
    {
        (_display displayCtrl _x) ctrlShow false;
    } forEach [
        BUILD_PANEL_LEFT,
        BUILD_PANEL_RIGHT,
        BUILD_PANEL_LEFT_HEADER,
        BUILD_PANEL_RIGHT_HEADER,
        BUILD_PANEL_LEFT_HEADER_BACKGROUND,
        BUILD_PANEL_RIGHT_HEADER_BACKGROUND,
        BUILD_PANEL_LEFT_CONTEXT,
        BUILD_PANEL_RIGHT_CONTEXT,
        BUILD_HEADER_RESOURCES
    ];
}] call CBA_fnc_addEventHandler;

["KPLIB_build_event_ended", {
    [_thisType, _thisId] call CBA_fnc_removeEventHandler;
    ["KPLIB_build_event_displayLoaded", _thisArgs] call CBA_fnc_removeEventHandler;
}, _displayLoadedEventId] call CBA_fnc_addEventHandlerArgs;

[_pos, _radius] call KPLIB_fnc_build_beginCore;

private _value = [_className, 0, 0, 0];
private _object = _value call KPLIB_fnc_build_createObject;

if (isNull _object) exitWith {
    [] call KPLIB_fnc_build_end;
};

private _singleBuildEvent = [_eventName, _eventArgs];

SVAR(cursorObject, vehicle _object);
SVAR(isBuilding, true);
SVAR(isSingleBuild, true);
SVAR(singleBuildEvent, _singleBuildEvent);

[] call KPLIB_fnc_build_refreshControls;
