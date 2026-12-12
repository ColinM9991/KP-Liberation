/*
    File: fn_fob_addRepackageAction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds the action that opens the repackage dialog to a FOB building.

    Parameter(s):
        _object - FOB building [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_object", objNull, [objNull]]
];

if (isNull _object) exitWith {};

_object addAction [
    ["<t color='#FFFF00'>", localize "STR_FOB_REPACKAGE", "</t> <img size='2' image='\a3\ui_f\data\igui\cfg\simpletasks\types\container_ca.paa'/>"] joinString "",
    {createDialog "liberation_repackage_fob";},
    nil,
    -754,
    false,
    true,
    "",
    "isNull (objectParent _this) && {player getVariable ['KPLIB_hasDirectAccess', false]}",
    20
];
