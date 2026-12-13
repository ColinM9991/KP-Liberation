/*
    File: fn_enemy_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets up the enemy module.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

KPLIB_enemyLogic = createHashMap;

SVAR(garrisons, createHashMap);
SVAR(operations, createHashMap);
SVAR(pendingOperations, 0);
SVAR(budget, COMMANDER_START_BUDGET);
SVAR(fortifications, createHashMap);
SVAR(lastIncomingTime, NEVER);
SVAR(garrisonQueues, createHashMap);
SVAR(garrisonPlans, createHashMap);
SVAR(garrisonRecords, createHashMap);
SVAR(transfers, []);
SVAR(defenders, []);
SVAR(defenderRanges, createHashMap);
SVAR(patrols, []);
SVAR(orphanPatrols, []);
SVAR(sightings, createHashMap);
SVAR(knownFobs, []);
SVAR(recon, []);
SVAR(installationKinds, createHashMap);
SVAR(installationObjects, createHashMap);
SVAR(mortarTimes, createHashMap);
SVAR(silencedSectors, []);
SVAR(reinforcementRequests, []);
SVAR(reinforcementTarget, "");
SVAR(reinforcementCall, 0);
SVAR(reservedSpawnPoints, []);
SVAR(objectivePosition, []);

["KPLIB_enemy_event_surrenderRequested", KPLIB_fnc_enemy_surrenderUnit] call CBA_fnc_addEventHandler;

["observation", "KPLIB_b_observationPost", "STR_FOB_UPGRADE_OBSERVATION", "Land_Cargo_Patrol_V2_F", [200, 0, 0]] call KPLIB_fnc_fob_registerUpgrade;

if (isServer) then {
    [PATROL_PROFILE_TYPE, createHashMapFromArray [
        ["spawn", KPLIB_fnc_enemy_spawnPatrol],
        ["despawn", KPLIB_fnc_enemy_despawnPatrol],
        ["canSpawn", {([] call KPLIB_fnc_core_getEnemyCount) <= KPLIB_cap_patrol}],
        ["getStrength", KPLIB_fnc_enemy_getProfileStrength],
        ["takeLosses", KPLIB_fnc_enemy_weakenProfile],
        ["persistent", true]
    ]] call KPLIB_fnc_profile_registerType;

    [BATTLEGROUP_PROFILE_TYPE, createHashMapFromArray [
        ["spawn", KPLIB_fnc_enemy_spawnBattlegroup],
        ["despawn", KPLIB_fnc_enemy_despawnBattlegroup],
        ["canSpawn", {
            params ["_profile"];

            !surfaceIsWater ([_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get)
        }],
        ["isActive", KPLIB_fnc_enemy_isBattlegroupActive],
        ["getStrength", KPLIB_fnc_enemy_getProfileStrength],
        ["takeLosses", KPLIB_fnc_enemy_weakenProfile],
        ["persistent", true]
    ]] call KPLIB_fnc_profile_registerType;

    [INSTALLATION_PROFILE_TYPE, createHashMapFromArray [
        ["spawn", KPLIB_fnc_enemy_spawnInstallation],
        ["despawn", KPLIB_fnc_enemy_despawnInstallation],
        ["isAlive", KPLIB_fnc_enemy_isInstallationAlive],
        ["destroyed", KPLIB_fnc_enemy_destroyInstallation],
        ["getStrength", {
            params ["_profile"];

            private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;

            INSTALLATION_CREW_STRENGTH * (_data getOrDefault ["crew", 0]) + (_data getOrDefault ["guards", 0])
        }],
        ["takeLosses", KPLIB_fnc_enemy_weakenInstallation],
        ["persistent", true]
    ]] call KPLIB_fnc_profile_registerType;

    ["antiAir", createHashMapFromArray [
        ["title", "STR_INSTALLATION_ANTIAIR"],
        ["statics", [["KPLIB_o_staticAA", "O_static_AA_F"], ["KPLIB_o_staticAA", "O_static_AA_F"]]]
    ]] call KPLIB_fnc_enemy_registerInstallation;
    ["mortar", createHashMapFromArray [
        ["title", "STR_INSTALLATION_MORTAR"],
        ["statics", [["KPLIB_o_staticMortar", "O_Mortar_01_F"], ["KPLIB_o_staticMortar", "O_Mortar_01_F"]]],
        ["update", KPLIB_fnc_enemy_fireMortar]
    ]] call KPLIB_fnc_enemy_registerInstallation;
    ["roadblock", createHashMapFromArray [
        ["title", "STR_INSTALLATION_ROADBLOCK"],
        ["statics", [["KPLIB_o_staticHMG", "O_HMG_01_high_F"]]],
        ["props", [["Land_BagFence_Long_F", 7, 60, 0], ["Land_BagFence_Long_F", 7, 300, 0], ["Land_CncBarrier_stripes_F", 5, 180, 0]]],
        ["onRoad", true]
    ]] call KPLIB_fnc_enemy_registerInstallation;
    ["jammer", createHashMapFromArray [
        ["title", "STR_INSTALLATION_JAMMER"],
        ["structure", "Land_TTowerSmall_2_F"],
        ["limit", 1],
        ["jamRange", JAMMER_RANGE]
    ]] call KPLIB_fnc_enemy_registerInstallation;

    [COURIER_PROFILE_TYPE, createHashMapFromArray [
        ["spawn", KPLIB_fnc_enemy_spawnCourier],
        ["despawn", KPLIB_fnc_enemy_despawnCourier],
        ["isAlive", {
            params ["_profile"];

            private _officer = ([_profile, "data", createHashMap] call KPLIB_fnc_profile_get) getOrDefault ["officer", objNull];

            alive _officer && {!captive _officer}
        }],
        ["destroyed", {
            params ["_profile"];

            private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
            private _officer = _data getOrDefault ["officer", objNull];
            private _position = [getPosATL _officer, [_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get] select (isNull _officer);

            _data set ["isAbandoned", true];

            ["KPLIB_enemy_event_courierKilled", [_profile, _position]] call CBA_fnc_localEvent;
        }]
    ]] call KPLIB_fnc_profile_registerType;

    [CONVOY_PROFILE_TYPE, createHashMapFromArray [
        ["spawn", KPLIB_fnc_enemy_spawnConvoy],
        ["despawn", KPLIB_fnc_enemy_despawnConvoy],
        ["isAlive", KPLIB_fnc_enemy_isConvoyAlive],
        ["destroyed", {
            params ["_profile"];

            ([_profile, "data", createHashMap] call KPLIB_fnc_profile_get) set ["isAbandoned", true];

            ["KPLIB_enemy_event_convoyDestroyed", [_profile]] call CBA_fnc_localEvent;
        }]
    ]] call KPLIB_fnc_profile_registerType;

    [TRANSFER_PROFILE_TYPE, createHashMapFromArray [
        ["spawn", KPLIB_fnc_enemy_spawnConvoy],
        ["despawn", KPLIB_fnc_enemy_despawnConvoy],
        ["isAlive", KPLIB_fnc_enemy_isConvoyAlive],
        ["destroyed", {
            params ["_profile"];

            ([_profile, "data", createHashMap] call KPLIB_fnc_profile_get) set ["isAbandoned", true];
        }]
    ]] call KPLIB_fnc_profile_registerType;

    ["raid", [] call KPLIB_fnc_enemy_getRaidOperation] call KPLIB_fnc_enemy_registerOperation;
    ["counterAttack", [] call KPLIB_fnc_enemy_getCounterAttackOperation] call KPLIB_fnc_enemy_registerOperation;
    ["airStrike", [] call KPLIB_fnc_enemy_getAirStrikeOperation] call KPLIB_fnc_enemy_registerOperation;
    ["fortify", [] call KPLIB_fnc_enemy_getFortifyOperation] call KPLIB_fnc_enemy_registerOperation;
    ["recon", [] call KPLIB_fnc_enemy_getReconOperation] call KPLIB_fnc_enemy_registerOperation;
    ["installation", [] call KPLIB_fnc_enemy_getInstallationOperation] call KPLIB_fnc_enemy_registerOperation;
    ["plantIeds", [] call KPLIB_fnc_enemy_getPlantIedsOperation] call KPLIB_fnc_enemy_registerOperation;
    ["transfer", [] call KPLIB_fnc_enemy_getTransferOperation] call KPLIB_fnc_enemy_registerOperation;

    ["KPLIB_enemy_event_playersSighted", KPLIB_fnc_enemy_addSightings] call CBA_fnc_addEventHandler;

    [] call KPLIB_fnc_enemy_registerObjectives;

    ["KPLIB_campaign_event_objectiveSecured", {
        params [["_marker", "", [""]], "", "", ["_kind", "", [""]]];

        if (_kind isNotEqualTo "comms") exitWith {};

        GVAR(silencedSectors) pushBackUnique _marker;

        ["KPLIB_intel_event_warningIssued", ["STR_OBJECTIVE_COMMS_CUT", [markerText _marker]]] call CBA_fnc_globalEvent;
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_persistence_event_load", KPLIB_fnc_enemy_load] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_save", KPLIB_fnc_enemy_save] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_loaded", {[] call KPLIB_fnc_enemy_start;}] call CBA_fnc_addEventHandler;

    ["EntityKilled", {_this call KPLIB_fnc_enemy_handleKill;}] call KPLIB_fnc_core_addMissionEventHandler;

    ["KPLIB_enemy_event_convoyHit", {
        params [["_vehicle", objNull, [objNull]]];

        [_vehicle getVariable ["KPLIB_enemy_convoy", locationNull]] call KPLIB_fnc_enemy_alertConvoy;
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_campaign_event_sectorActivated", KPLIB_fnc_enemy_requestGarrison] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_sectorDeactivated", {
        ["KPLIB_enemy_event_garrisonReleased", _this] call CBA_fnc_globalEvent;
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_campaign_event_garrisonSpawned", KPLIB_fnc_enemy_watchGarrison] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_garrisonReported", KPLIB_fnc_enemy_storeGarrison] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_sectorCaptured", KPLIB_fnc_enemy_reactToCapture] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_sectorLost", {
        params [["_marker", "", [""]]];

        GVAR(garrisonRecords) deleteAt _marker;
        [] call KPLIB_fnc_enemy_redirectBattlegroups;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_campaign_event_sectorDefended", {
        params [["_marker", "", [""]]];

        [markerPos _marker, KPLIB_range_sectorCapture * DEFENCE_SURRENDER_RADIUS_FACTOR, true] call KPLIB_fnc_enemy_surrenderUnits;
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_fob_event_lost", {
        [] call KPLIB_fnc_enemy_redirectBattlegroups;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_fob_event_defended", {
        params [["_position", [0, 0, 0], [[]]]];

        [_position, KPLIB_range_sectorCapture * DEFENCE_SURRENDER_RADIUS_FACTOR, true] call KPLIB_fnc_enemy_surrenderUnits;
    }] call CBA_fnc_addEventHandler;
};

if (isServer || !hasInterface) then {
    ["KPLIB_enemy_event_garrisonRequested", KPLIB_fnc_enemy_spawnGarrison] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_garrisonReleased", KPLIB_fnc_enemy_removeGarrison] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_convoyAlerted", KPLIB_fnc_enemy_dismountConvoy] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_convoyWatchRequested", KPLIB_fnc_enemy_watchConvoyVehicle] call CBA_fnc_addEventHandler;
    ["KPLIB_core_event_started", {
        [KPLIB_fnc_enemy_scanSightings, KNOWLEDGE_INTERVAL] call CBA_fnc_addPerFrameHandler;
    }] call CBA_fnc_addEventHandler;

    ["GroupCreated", {
        params ["_group"];

        if ((side _group) isEqualTo KPLIB_side_enemy) then {
            [_group] call KPLIB_fnc_enemy_watchGroupDetection;
        };
    }] call KPLIB_fnc_core_addMissionEventHandler;
};

if (hasInterface) then {
    ["KPLIB_core_event_playerReady", {[] call KPLIB_fnc_enemy_initMarkers;}] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_battlegroupSpawned", KPLIB_fnc_enemy_showBattlegroup] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_attackIncoming", KPLIB_fnc_enemy_showIncoming] call CBA_fnc_addEventHandler;
    ["KPLIB_enemy_event_reinforcementsCalled", {
        params [["_marker", "", [""]]];

        ["lib_reinforcements", [markerText _marker]] call BIS_fnc_showNotification;
    }] call CBA_fnc_addEventHandler;
};

["Module initialized", "ENEMY"] call KPLIB_fnc_core_log;
