/*
    File: fn_player_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the local player state and registers the module's event handlers. Runs on every
        machine before mission objects are initialized.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

KPLIB_playerLogic = createHashMap;

if (isServer) then {
    SVAR(records, createHashMap);
    SVAR(respawnLoadouts, createHashMap);

    addMissionEventHandler ["EntityKilled", {
        params ["_unit"];

        if (isPlayer _unit) then {
            [getPlayerUID _unit, side group _unit] call KPLIB_fnc_player_deleteRecord;
            _unit connectTerminalToUAV objNull;

            if (!isNull objectParent _unit) then {
                moveOut _unit;
            };
        };
    }];

    ["KPLIB_player_event_gearRemoved", {
        params ["_unit", "_items"];

        [format ["Found %1 at player %2", _items, name _unit], "BLACKLIST"] call KPLIB_fnc_core_log;
    }] call CBA_fnc_addEventHandler;

    addMissionEventHandler ["HandleDisconnect", {_this call KPLIB_fnc_player_handleDisconnect}];

    ["KPLIB_persistence_event_load", KPLIB_fnc_player_loadRecords] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_save", KPLIB_fnc_player_saveRecords] call CBA_fnc_addEventHandler;
    ["KPLIB_player_event_recordRequested", KPLIB_fnc_player_sendRecord] call CBA_fnc_addEventHandler;
    ["KPLIB_player_event_recordDiscarded", {
        params [["_unit", objNull, [objNull]]];

        [getPlayerUID _unit, side group _unit] call KPLIB_fnc_player_deleteRecord;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_player_event_respawnLoadoutSaved", {
        params [["_unit", objNull, [objNull]], ["_loadout", [], [[]]]];

        private _key = [getPlayerUID _unit, side group _unit] call KPLIB_fnc_player_getRecordKey;

        GVAR(respawnLoadouts) set [_key, _loadout];
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_player_event_channelRequested", KPLIB_fnc_player_assignChannel] call CBA_fnc_addEventHandler;
};

["KPLIB_player_event_leaderSelected", {
    params [["_group", grpNull, [grpNull]], ["_unit", objNull, [objNull]]];

    if (local _group) then {
        _group selectLeader _unit;
    };

    if (hasInterface && {player in units _group}) then {
        [format [localize "STR_PLAYER_NEW_LEADER", name _unit]] call CBA_fnc_notify;
    };
}] call CBA_fnc_addEventHandler;

if (!hasInterface) exitWith {};

private _teamColors = createHashMapFromArray NAME_TAG_TEAM_COLORS;
private _radioMod = [] call KPLIB_fnc_player_getRadioMod;

SVAR(introDone, false);
SVAR(showHowToPlay, false);
SVAR(howToPlay, false);
SVAR(forceRedeploy, false);
SVAR(mobileRespawnTime, 0);
SVAR(deployCamera, objNull);
SVAR(deployPositions, []);
SVAR(haloJumping, false);
SVAR(lastHaloJump, -6000);
SVAR(cinematicActive, false);
SVAR(cinematicFirstShot, true);
SVAR(cinematicCamera, objNull);
SVAR(cinematicLastShot, -1);
SVAR(cinematicLastPosition, []);
SVAR(respawnLoadout, []);
SVAR(respawnLoadoutName, "");
SVAR(lastLoadoutName, "");
SVAR(record, []);
SVAR(arsenalBackpack, "");
SVAR(arsenalLoadouts, []);
SVAR(arsenalPlayers, []);
SVAR(squadCamera, objNull);
SVAR(squadTarget, objNull);
SVAR(squadHandler, -1);
SVAR(squadMembers, []);
SVAR(squadSelected, objNull);
SVAR(squadView, []);
SVAR(squadAction, "");
SVAR(tutorial, locationNull);
SVAR(tutorialMachine, locationNull);
SVAR(tutorialNextTick, 0);
SVAR(iconedGroups, []);
SVAR(groupIconTicks, 0);
SVAR(options, createHashMap);
SVAR(optionsHandler, -1);
SVAR(optionsGroups, []);
SVAR(optionsMembers, []);
SVAR(optionsSignature, []);
SVAR(optionsGroup, grpNull);
SVAR(viewFactor, 1);
SVAR(viewFactorHandler, -1);
SVAR(viewFactorLow, 0);
SVAR(viewFactorHigh, 0);
SVAR(unitMarkers, []);
SVAR(unitMarkerHandler, -1);
SVAR(unitMarkerTicks, 0);
SVAR(unitMarkerCount, 0);
SVAR(overlayHandler, -1);
SVAR(overlayDrawHandler, -1);
SVAR(overlayGroups, []);
SVAR(overlayUnits, []);
SVAR(nameTagColors, _teamColors);
SVAR(radioMod, _radioMod);
SVAR(commsText, "");

["KPLIB_core_event_playerReady", {[] call KPLIB_fnc_player_init;}] call CBA_fnc_addEventHandler;
["KPLIB_core_event_playerSpawned", KPLIB_fnc_player_handleSpawn] call CBA_fnc_addEventHandler;
["KPLIB_player_event_recordReceived", KPLIB_fnc_player_receiveRecord] call CBA_fnc_addEventHandler;
["KPLIB_campaign_event_ended", {
    params [["_stats", [], [[]]]];

    player allowDamage false;
    (vehicle player) allowDamage false;
    KPLIB_endgame = 1;

    [KPLIB_fnc_player_showEndScreen, [_stats], END_SCREEN_START_DELAY] call CBA_fnc_waitAndExecute;
}] call CBA_fnc_addEventHandler;

["Module initialized", "PLAYER"] call KPLIB_fnc_core_log;
