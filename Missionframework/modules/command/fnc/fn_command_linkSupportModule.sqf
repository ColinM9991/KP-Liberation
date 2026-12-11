/*
    File: fn_command_linkSupportModule.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Links the player unit to the support requester and artillery provider modules, if the support
        module setting allows it for this player. A respawned player is unlinked from the old unit.

    Parameter(s):
        _unit - New player unit [OBJECT, defaults to player]
        _corpse - Previous player unit, null on the first spawn [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", player, [objNull]],
    ["_corpse", objNull, [objNull]]
];

private _isAllowed = switch (KPLIB_param_supportModule) do {
    case 1: {_unit isEqualTo ([] call KPLIB_fnc_command_getCommander) || {(getPlayerUID _unit) in KPLIB_whitelist_supportModule}};
    case 2: {true};
    default {false};
};

if (!_isAllowed) exitWith {};

[
    {
        !isNil "KPLIB_param_supportModule_req"
        && {!isNil "KPLIB_param_supportModule_arty"}
        && {time > SUPPORT_MODULE_START_DELAY}
    },
    {
        params ["_unit", "_corpse"];

        if (!isNull _corpse) then {
            KPLIB_param_supportModule_req synchronizeObjectsRemove [_corpse];
            _corpse synchronizeObjectsRemove [KPLIB_param_supportModule_req];
        };

        [_unit, KPLIB_param_supportModule_req, KPLIB_param_supportModule_arty] call BIS_fnc_addSupportLink;

        if (isNull _corpse && {!isServer}) then {
            [KPLIB_param_supportModule_req] call BIS_fnc_moduleSupportsInitRequester;
            [KPLIB_param_supportModule_arty] call BIS_fnc_moduleSupportsInitProvider;
        };
    },
    [_unit, _corpse]
] call CBA_fnc_waitUntilAndExecute;
