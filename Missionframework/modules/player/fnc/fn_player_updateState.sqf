/*
    File: fn_player_updateState.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Updates the values on the player unit that the action conditions and the overlay read: nearest
        FOB, access rights, distance to the start base, nearby arsenal and mobile respawn, nearest
        sector and production site, and the assigned Zeus module.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _fobPosition = [0, 0, 0];
private _fobDistance = STATE_NO_FOB_DISTANCE;
private _fobName = "";

if (([] call KPLIB_fnc_fob_getFobs) isNotEqualTo []) then {
    _fobPosition = [] call KPLIB_fnc_fob_getNearest;
    _fobDistance = player distance2D _fobPosition;

    if (_fobDistance < KPLIB_range_fob) then {
        _fobName = ["FOB", [_fobPosition] call KPLIB_fnc_fob_getName] joinString " ";
    };
};

private _startDistance = player distance2D startbase;
private _production = [] call KPLIB_fnc_resources_getProduction;
private _productionSector = [STATE_PRODUCTION_RADIUS] call KPLIB_fnc_campaign_getNearestSector;

player setVariable ["KPLIB_fobDist", _fobDistance];
player setVariable ["KPLIB_fobName", _fobName];
player setVariable ["KPLIB_fobPos", _fobPosition];
player setVariable ["KPLIB_hasDirectAccess",
    (getPlayerUID player) in KPLIB_whitelist_cmdrActions
    || {player isEqualTo ([] call KPLIB_fnc_command_getCommander)}
    || {serverCommandAvailable "#kick"}
];
player setVariable ["KPLIB_isAwayFromStart", _startDistance > STATE_STARTBASE_SAFE_RADIUS];
player setVariable ["KPLIB_isNearStart", _startDistance < STATE_STARTBASE_NEAR_RADIUS];

if (KPLIB_param_mobileArsenal) then {
    player setVariable ["KPLIB_isNearArsenal",
        ((player nearObjects [KPLIB_b_arsenal, STATE_ARSENAL_RADIUS]) findIf {getObjectType _x >= 8}) != -1
    ];
};

if (KPLIB_param_mobileRespawn) then {
    player setVariable ["KPLIB_isNearMobRespawn",
        (player nearEntities [[KPLIB_b_mobileRespawn, KPLIB_b_potato01], STATE_MOBILE_RESPAWN_RADIUS]) isNotEqualTo []
    ];
};

player setVariable ["KPLIB_nearProd", [_production, _production findIf {(_x select 1) isEqualTo _productionSector}, []] call KPLIB_fnc_core_selectOrDefault];
player setVariable ["KPLIB_nearSector", [KPLIB_range_sectorActivation] call KPLIB_fnc_campaign_getNearestSector];
player setVariable ["KPLIB_ownedZeusModule", getAssignedCuratorLogic player];

[] call KPLIB_fnc_core_setDiscordState;
