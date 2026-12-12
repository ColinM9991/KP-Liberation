/*
    File: fn_intel_attackRoadblock.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends an enemy squad against the checkpoint of roadblock duty.

    Parameter(s):
        _roadblock - State of roadblock duty [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_roadblock", createHashMap, [createHashMap]]
];

private _checkpoint = _roadblock get "position";
private _start = (_checkpoint getPos [ROADBLOCK_ATTACK_DISTANCE, random 360]) findEmptyPosition [0, 100, "Man"];

if (_start isEqualTo []) exitWith {};

private _group = createGroup [KPLIB_side_enemy, true];

[_group, ([] call KPLIB_fnc_enemy_getSquadComposition) apply {[_x, _start, "PRIVATE", 5]}, {}, {
    params ["_group", "_checkpoint"];

    [_group, _checkpoint, 50, ["MOVE"], ["FULL", "AWARE", "RED", 30]] call KPLIB_fnc_core_addWaypoints;
    [_group, _checkpoint, 50, ["SAD", "SAD", "CYCLE"]] call KPLIB_fnc_core_addWaypoints;

    private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

    if (!isNull _headlessClient) then {
        _group setGroupOwner (owner _headlessClient);
    };
}, _checkpoint] call KPLIB_fnc_core_spawnUnits;

["KPLIB_intel_event_warningIssued", ["STR_SECONDARY_ROADBLOCK_ATTACK", []]] call CBA_fnc_globalEvent;
