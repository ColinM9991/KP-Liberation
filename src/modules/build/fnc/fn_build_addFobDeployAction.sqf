/*
    File: fn_build_addFobDeployAction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds the action that starts the build of a FOB to a FOB box or a FOB truck.

    Parameter(s):
        _object - FOB box or FOB truck [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_object", objNull, [objNull]]
];

if (isNull _object) exitWith {};

if (isNil "FOB_build_in_progress") then {
    FOB_build_in_progress = false;
};

_object addAction [
    ["<t color='#FFFF00'>", localize "STR_FOB_ACTION", "</t> <img size='2' image='\a3\ui_f\data\igui\cfg\simpletasks\types\container_ca.paa'/>"] joinString "",
    {_this call KPLIB_fnc_build_requestFob;},
    nil,
    -752,
    false,
    true,
    "",
    "isNull (objectParent _this) && {!FOB_build_in_progress} && {player getVariable ['KPLIB_hasDirectAccess', false] || {['construction'] call KPLIB_fnc_command_hasPermission}} && {player getVariable ['KPLIB_isAwayFromStart', false]} && {!(surfaceIsWater getPos player)}",
    10
];
