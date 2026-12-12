/*
    File: fn_intel_markRoute.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks where an enemy courier or convoy leaves from and where it is going.

    Parameter(s):
        _name - Name of the mission [STRING, defaults to ""]
        _origin - Sector it leaves from [STRING, defaults to ""]
        _destination - Sector it drives to [STRING, defaults to ""]
        _text - Stringtable key of the marker text [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_name", MISSION_NONE, [""]],
    ["_origin", "", [""]],
    ["_destination", "", [""]],
    ["_text", "", [""]]
];

{
    _x params ["_markerName", "_sector", "_type"];

    private _marker = createMarker [format ["%1_%2", _markerName, _name], markerPos _sector];

    _marker setMarkerTypeLocal _type;
    _marker setMarkerColorLocal KPLIB_color_enemyActive;
    _marker setMarkerText (localize _text);
} forEach [[MISSION_MARKER, _origin, "hd_start"], [MISSION_ZONE_MARKER, _destination, "hd_end"]];
