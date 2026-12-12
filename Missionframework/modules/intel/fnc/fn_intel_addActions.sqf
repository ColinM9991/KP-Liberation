/*
    File: fn_intel_addActions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_core_event_playerSpawned handler on clients. Adds the actions to capture a surrendered
        unit, to pick up an intel document and to open the secondary missions.

    Parameter(s):
        _player - Player unit [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_player", objNull, [objNull]]
];

_player addAction [
    format ["<t color='#FFFF00'>%1</t>", localize "STR_SECONDARY_CAPTURE"],
    {
        [["captive"] call KPLIB_fnc_intel_getActionTarget] join (group player);
    },
    nil,
    -850,
    true,
    true,
    "",
    "!isNull (['captive'] call KPLIB_fnc_intel_getActionTarget)"
];

_player addAction [
    format ["<t color='#FFFF00'>%1</t>", localize "STR_INTEL"],
    {
        ["KPLIB_intel_event_documentTaken", [["document"] call KPLIB_fnc_intel_getActionTarget]] call CBA_fnc_serverEvent;
    },
    nil,
    -849,
    true,
    true,
    "",
    "!isNull (['document'] call KPLIB_fnc_intel_getActionTarget)"
];

_player addAction [
    format ["<t color='#FFFF00'>%1</t>", localize "STR_SECONDARY_OBJECTIVES"],
    {
        [] call KPLIB_fnc_intel_openMissions;
    },
    nil,
    -760,
    false,
    true,
    "",
    "
        isNull (objectParent _originalTarget)
        && {alive _originalTarget}
        && {
            _originalTarget getVariable ['KPLIB_fobDist', 99999] < 20
            || {_originalTarget getVariable ['KPLIB_isNearStart', false]}
        }
        && {
            _originalTarget getVariable ['KPLIB_hasDirectAccess', false]
            || {[5] call KPLIB_fnc_command_hasPermission}
        }
    "
];
