/*
    File: fn_player_styleUnitMarker.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets the type, size and text of a unit map marker: the name of a player, the group position of an AI,
        or the crew and type of a vehicle.

    Parameter(s):
        _object - Unit or vehicle the marker follows [OBJECT, defaults to objNull]
        _marker - Marker name [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_object", objNull, [objNull]],
    ["_marker", "", [""]]
];

if (_object isKindOf "CAManBase" && {isPlayer _object}) exitWith {
    _marker setMarkerTypeLocal ([UNIT_MARKER_TYPE_PLAYER, UNIT_MARKER_TYPE_WOUNDED] select (lifeState _object == INCAPACITATED));
    _marker setMarkerSizeLocal UNIT_MARKER_SIZE;
    _marker setMarkerTextLocal ([_object] call KPLIB_fnc_player_getUnitName);
};

if (_object isKindOf "CAManBase") exitWith {
    _marker setMarkerTypeLocal UNIT_MARKER_TYPE_AI;
    _marker setMarkerSizeLocal UNIT_MARKER_SIZE_AI;
    _marker setMarkerTextLocal str ([_object] call KPLIB_fnc_player_getUnitPositionId);
};

private _crew = (crew _object) apply {
    [str ([_x] call KPLIB_fnc_player_getUnitPositionId), name _x] select (isPlayer _x)
};

_marker setMarkerTypeLocal UNIT_MARKER_TYPE_VEHICLE;
_marker setMarkerSizeLocal UNIT_MARKER_SIZE;
_marker setMarkerTextLocal format ["%1 (%2)", _crew joinString ", ", getText (configOf _object >> "displayName")];
