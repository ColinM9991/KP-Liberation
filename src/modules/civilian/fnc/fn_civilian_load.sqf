/*
    File: fn_civilian_load.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_load handler. Restores the civilian reputation, the guerilla strength and the IED sites.

    Parameter(s):
        _data - Save data by key [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

private _reputation = _data getOrDefault ["civRep", 0];
private _strength = (_data getOrDefault ["guerillaStrength", 0]) max 0;

PSVAR(reputation, _reputation);
PSVAR(guerillaStrength, _strength);

private _townReputation = createHashMapFromArray (_data getOrDefault ["townReputation", []]);
private _civilAffairs = createHashMapFromArray (_data getOrDefault ["civilAffairs", []]);

SVAR(townReputation, _townReputation);
SVAR(civilAffairs, _civilAffairs);

{
    _x params [["_position", [0, 0, 0], [[]]], ["_trigger", "pressure", [""]], ["_variant", "single", [""]], ["_sideIndex", 0, [0]]];

    [_position, _trigger, _variant, [[KPLIB_side_enemy, KPLIB_side_resistance], _sideIndex, KPLIB_side_enemy] call KPLIB_fnc_core_selectOrDefault] call KPLIB_fnc_civilian_addIedSite;
} forEach (_data getOrDefault ["iedSites", []]);

if (count _data > 0) then {
    [] call KPLIB_fnc_civilian_applyReputation;
};
