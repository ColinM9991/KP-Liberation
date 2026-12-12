/*
    File: fn_intel_addActions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_core_event_playerSpawned handler on clients. Adds the capture, intel and secondary mission actions.

    Parameter(s):
        _player - Player unit [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_player", objNull, [objNull]]
];

[
    _player,
    "capturePrisoner",
    localize "STR_SECONDARY_CAPTURE",
    {
        [["captive"] call KPLIB_fnc_intel_getActionTarget] join (group player);
    },
    "!isNull (['captive'] call KPLIB_fnc_intel_getActionTarget)",
    -850,
    "#FFFF00",
    "",
    [],
    false,
    true
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "takeIntel",
    localize "STR_INTEL",
    {
        ["KPLIB_intel_event_documentTaken", [["document"] call KPLIB_fnc_intel_getActionTarget]] call CBA_fnc_serverEvent;
    },
    "!isNull (['document'] call KPLIB_fnc_intel_getActionTarget)",
    -849,
    "#FFFF00",
    "",
    [],
    false,
    true
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "searchCar",
    localize "STR_SECONDARY_ROADBLOCK_SEARCH",
    {
        ["KPLIB_intel_event_carSearchRequested", [["car"] call KPLIB_fnc_intel_getActionTarget, player]] call CBA_fnc_serverEvent;
    },
    "!isNull (['car'] call KPLIB_fnc_intel_getActionTarget)",
    -848,
    "#FFFF00",
    "",
    [],
    false,
    true
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "secondaryMissions",
    localize "STR_SECONDARY_OBJECTIVES",
    {
        [] call KPLIB_fnc_intel_openMissions;
    },
    "
        isNull (objectParent _originalTarget)
        && {alive _originalTarget}
        && {
            _originalTarget getVariable ['KPLIB_fobDist', 99999] < 20
            || {_originalTarget getVariable ['KPLIB_isNearStart', false]}
        }
        && {
            _originalTarget getVariable ['KPLIB_hasDirectAccess', false]
            || {['misc'] call KPLIB_fnc_command_hasPermission}
        }
    ",
    -760,
    "#FFFF00",
    "",
    [],
    true
] call KPLIB_fnc_core_addPlayerAction;
