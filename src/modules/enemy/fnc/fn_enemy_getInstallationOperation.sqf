/*
    File: fn_enemy_getInstallationOperation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Builds the installation operation, with which the commander sets up an anti-air site, mortar position, roadblock or jammer near the front.

    Parameter(s):
        None

    Returns:
        Operation definition for KPLIB_fnc_enemy_registerOperation [HASHMAP]
*/

#include "..\defines.hpp"

createHashMapFromArray [
    ["cost", INSTALLATION_COST],
    ["getPreparation", {INSTALLATION_PREPARATION}],
    ["getTargets", {
        private _installations = [] call KPLIB_fnc_enemy_getInstallations;

        if (count _installations >= INSTALLATION_MAX) exitWith {[]};

        private _front = (([] call KPLIB_fnc_campaign_getPlayerSectors) apply {markerPos _x}) + ([] call KPLIB_fnc_fob_getFobs);
        private _candidates = ([] call KPLIB_fnc_campaign_getEnemySectors) - ([] call KPLIB_fnc_campaign_getActiveSectors) - (_installations apply {_x select 1});

        _candidates select {
            private _position = markerPos _x;

            (_front findIf {(_x distance2D _position) < FORTIFY_FRONT_RANGE}) > -1
        }
    }],
    ["getScore", {
        params [["_marker", "", [""]]];

        if (
            _marker isEqualTo ""
            || {[_marker] call KPLIB_fnc_campaign_isPlayerSector}
            || {_marker in ([] call KPLIB_fnc_campaign_getActiveSectors)}
        ) exitWith {0};

        private _value = (createHashMapFromArray COMMANDER_SECTOR_VALUES) getOrDefault [[_marker] call KPLIB_fnc_campaign_getSectorType, 0];

        (_value / 4) * (1 + random 0.5)
    }],
    ["launch", {
        params [["_marker", "", [""]]];

        private _standing = ([] call KPLIB_fnc_enemy_getInstallations) apply {_x select 0};

        if (
            count _standing >= INSTALLATION_MAX
            || {[_marker] call KPLIB_fnc_campaign_isPlayerSector}
            || {_marker in ([] call KPLIB_fnc_campaign_getActiveSectors)}
        ) exitWith {false};

        private _kinds = (keys GVAR(installationKinds)) select {
            private _kind = _x;

            ({_x isEqualTo _kind} count _standing) < ((GVAR(installationKinds) get _kind) getOrDefault ["limit", INSTALLATION_MAX])
        };

        if (_kinds isEqualTo []) exitWith {false};

        [_marker, selectRandom _kinds] call KPLIB_fnc_enemy_createInstallation
    }]
]
