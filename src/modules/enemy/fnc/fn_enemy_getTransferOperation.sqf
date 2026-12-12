/*
    File: fn_enemy_getTransferOperation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the operation that moves troops from a strong enemy garrison to a weakened one by road.

    Parameter(s):
        None

    Returns:
        Operation definition [HASHMAP]
*/

#include "..\defines.hpp"

createHashMapFromArray [
    ["cost", TRANSFER_COST],
    ["getPreparation", {TRANSFER_PREPARATION}],
    ["getTargets", {
        private _active = [] call KPLIB_fnc_campaign_getActiveSectors;
        private _targeted = GVAR(transfers) apply {([_x, "data", createHashMap] call KPLIB_fnc_profile_get) getOrDefault ["target", ""]};

        (keys GVAR(garrisonRecords)) select {
            !(_x in _active)
            && {!(_x in _targeted)}
            && {((GVAR(garrisonRecords) get _x) select 0) < TRANSFER_THRESHOLD}
        }
    }],
    ["getScore", {
        params [["_marker", "", [""]]];

        private _record = GVAR(garrisonRecords) getOrDefault [_marker, [1]];
        private _value = (createHashMapFromArray COMMANDER_SECTOR_VALUES) getOrDefault [[_marker] call KPLIB_fnc_campaign_getSectorType, 0];

        (_value / 4) * (1 - (_record select 0)) * (1 + random 0.5)
    }],
    ["launch", {
        params [["_marker", "", [""]]];

        if (_marker isEqualTo "" || {[_marker] call KPLIB_fnc_campaign_isPlayerSector}) exitWith {false};

        private _position = markerPos _marker;
        private _active = [] call KPLIB_fnc_campaign_getActiveSectors;
        private _donors = (([] call KPLIB_fnc_campaign_getEnemySectors) select {
            _x isNotEqualTo _marker
            && {!(_x in _active)}
            && {((GVAR(garrisonRecords) getOrDefault [_x, [1]]) select 0) >= TRANSFER_DONOR_MIN}
            && {((markerPos _x) distance2D _position) < TRANSFER_MAX_DISTANCE}
        }) apply {[(markerPos _x) distance2D _position, _x]};

        if (_donors isEqualTo []) exitWith {false};

        _donors sort true;

        private _donor = (_donors select 0) select 1;
        private _troops = ["army"] call KPLIB_fnc_enemy_getSquadComposition;
        private _data = createHashMapFromArray [
            ["destination", _position],
            ["vehicles", [KPLIB_o_mrap, KPLIB_o_transportTruck]],
            ["troops", _troops],
            ["target", _marker],
            ["share", TRANSFER_SHARE],
            ["troopCount", count _troops]
        ];
        private _profile = [TRANSFER_PROFILE_TYPE, KPLIB_side_enemy, markerPos _donor, [_position], CONVOY_SPEED, _data] call KPLIB_fnc_profile_create;

        if (isNull _profile) exitWith {false};

        GVAR(transfers) pushBack _profile;

        private _donorRecord = GVAR(garrisonRecords) getOrDefault [_donor, [1, [], false]];
        _donorRecord set [0, (_donorRecord select 0) - TRANSFER_SHARE];
        GVAR(garrisonRecords) set [_donor, _donorRecord];

        [format ["Transfer from %1 to %2 sent", markerText _donor, markerText _marker], "ENEMY"] call KPLIB_fnc_core_log;

        true
    }]
]
