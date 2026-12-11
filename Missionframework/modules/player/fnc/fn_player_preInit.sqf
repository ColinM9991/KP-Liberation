/*
    File: fn_player_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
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
    addMissionEventHandler ["EntityKilled", {
        params ["_unit"];

        if (isPlayer _unit) then {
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
};

if (!hasInterface) exitWith {};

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

["KPLIB_core_event_playerReady", {[] call KPLIB_fnc_player_init;}] call CBA_fnc_addEventHandler;
["KPLIB_core_event_playerSpawned", KPLIB_fnc_player_handleSpawn] call CBA_fnc_addEventHandler;

["Module initialized", "PLAYER"] call KPLIB_fnc_core_log;
