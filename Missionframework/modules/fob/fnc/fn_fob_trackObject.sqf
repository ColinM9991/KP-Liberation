/*
    File: fn_fob_trackObject.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Remembers an object that was placed during the mission, so that the save can find it.

    Parameter(s):
        _object - Object that was placed [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]]
];

if (isNull _object || {_object isKindOf "CAManBase"}) exitWith {};

GVAR(placedObjects) pushBackUnique _object;
