/*
    File: fn_resources_showCrateValue.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the player how much a crate holds and makes sure the crate can be sling loaded.

    Parameter(s):
        _crate - Crate to check [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_crate", objNull, [objNull]]
];

hint format [localize "STR_ACTION_CRATE_VALUE_HINT", _crate getVariable ["KPLIB_crate_value", 0]];

if (!ropeAttachEnabled _crate) then {
    ["KPLIB_resources_event_crateLooseChanged", [_crate, true]] call CBA_fnc_globalEvent;
};
