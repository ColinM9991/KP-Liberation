/*
    File: fn_enemy_getRaidOperation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Builds the definition of the raid operation: a battlegroup against a player FOB or sector. The
        commander prefers FOBs and valuable sectors that lie close to ground it still holds.

    Parameter(s):
        None

    Returns:
        Operation definition [HASHMAP]
*/

#include "..\defines.hpp"


private _canRaid = {
    KPLIB_param_aggressivity > ATTACK_MIN_AGGRESSIVITY
    && {([] call KPLIB_fnc_core_getPlayerCount) >= 6 / KPLIB_param_aggressivity}
    && {([] call KPLIB_fnc_enemy_getReadiness) >= 60 - 5 * KPLIB_param_aggressivity}
    && {([] call KPLIB_fnc_core_getEnemyCount) < KPLIB_cap_battlegroup}
    && {diag_fps > BATTLEGROUP_MIN_FPS}
};

createHashMapFromArray [
    ["cost", RAID_COST],
    ["canRaid", _canRaid],
    ["getPreparation", {RAID_PREPARATION / KPLIB_param_aggressivity}],
    ["getTargets", {
        if !([] call (GVAR(operations) get "raid" get "canRaid")) exitWith {[]};

        private _sectorValues = createHashMap;

        {
            _x params ["_sectors", "_value"];

            {
                _sectorValues set [_x, _value];
            } forEach _sectors;
        } forEach COMMANDER_SECTOR_VALUES;

        (([] call KPLIB_fnc_fob_getFobs) apply {[_x, RAID_FOB_VALUE]})
        + (([] call KPLIB_fnc_campaign_getPlayerSectors) apply {[markerPos _x, _sectorValues getOrDefault [_x, 1]]})
    }],
    ["getScore", {
        params [["_target", [], [[]]]];

        _target params [["_position", [0, 0, 0]], ["_value", 0]];

        private _enemySectors = KPLIB_sectors_all - ([] call KPLIB_fnc_campaign_getPlayerSectors);

        if (_enemySectors isEqualTo []) exitWith {0};

        private _distance = selectMin (_enemySectors apply {(markerPos _x) distance2D _position});

        _value * (1 + random 0.5) / (1 + _distance / RAID_DISTANCE_SCALE)
    }],
    ["launch", {
        params [["_target", [], [[]]]];

        if !([] call (GVAR(operations) get "raid" get "canRaid")) exitWith {false};

        [_target select 0, (random 100) < BATTLEGROUP_INFANTRY_CHANCE] call KPLIB_fnc_enemy_spawnBattlegroup;

        true
    }]
]
