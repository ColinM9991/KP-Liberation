/*
    File: fn_persistence_addAdminAction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_core_event_playerSpawned handler on clients. Adds the campaign save action for admins.

    Parameter(s):
        _player - Spawned player unit [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_player", objNull, [objNull]]
];

[
    _player,
    "campaignSave",
    localize "STR_PERSISTENCE_ADMIN_ACTION",
    {[] call KPLIB_fnc_persistence_openAdmin;},
    "alive _originalTarget && {isServer || {serverCommandAvailable '#kick'}}",
    ADMIN_ACTION_PRIORITY,
    "#FF8000"
] call KPLIB_fnc_core_addPlayerAction;
