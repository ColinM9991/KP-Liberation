/*
    File: fn_campaign_createSectorMachine.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the state machine every sector runs through on the server. It processes the sectors
        KPLIB_fnc_campaign_getScanSectors lists, one per frame.
        Enemy sectors: enemy, activating, spawning, active, then captured or back to enemy. A failed activation waits in cooldown.
        Player sectors: held, contested, defending, vulnerable, then lost or defended. Only one sector or FOB is attacked at a time.

    Parameter(s):
        None

    Returns:
        State machine [LOCATION]
*/

#include "..\defines.hpp"

private _stateMachine = [KPLIB_fnc_campaign_getScanSectors, true] call CBA_statemachine_fnc_create;

[_stateMachine, {}, {}, {}, "idle"] call CBA_statemachine_fnc_addState;

[_stateMachine, KPLIB_fnc_campaign_scanEnemySector, KPLIB_fnc_campaign_enterState, {}, "enemy"] call CBA_statemachine_fnc_addState;

[_stateMachine, KPLIB_fnc_campaign_scanEnemySector, {
    [_this] call KPLIB_fnc_campaign_enterState;
    _this setVariable ["KPLIB_campaign_opforCount", [] call KPLIB_fnc_core_getEnemyCount];
    [_this, true] call KPLIB_fnc_campaign_setSectorActive;
}, {}, "activating"] call CBA_statemachine_fnc_addState;

[_stateMachine, {}, KPLIB_fnc_campaign_enterState, {
    [_this, false] call KPLIB_fnc_campaign_setSectorActive;
}, "cooldown"] call CBA_statemachine_fnc_addState;

[_stateMachine, {}, {
    [_this] call KPLIB_fnc_campaign_enterState;
    _this setVariable ["KPLIB_campaign_garrisoned", false];
    ["KPLIB_campaign_event_sectorActivated", [SECTOR_MARKER(_this), _this getVariable "KPLIB_campaign_opforCount"]] call CBA_fnc_localEvent;
}, {}, "spawning"] call CBA_statemachine_fnc_addState;

[_stateMachine, KPLIB_fnc_campaign_scanActiveSector, {
    [_this] call KPLIB_fnc_campaign_enterState;
    _this setVariable ["KPLIB_campaign_despawnTime", time + DESPAWN_DELAY];
}, {}, "active"] call CBA_statemachine_fnc_addState;

[_stateMachine, {}, {
    [_this] call KPLIB_fnc_campaign_enterState;
    [_this] call KPLIB_fnc_campaign_captureSector;
}, {
    [_this, false] call KPLIB_fnc_campaign_setSectorActive;
    ["KPLIB_campaign_event_sectorDeactivated", [SECTOR_MARKER(_this), true]] call CBA_fnc_localEvent;
}, "captured"] call CBA_statemachine_fnc_addState;

[_stateMachine, KPLIB_fnc_campaign_scanHeldSector, KPLIB_fnc_campaign_enterState, {}, "held"] call CBA_statemachine_fnc_addState;

[_stateMachine, KPLIB_fnc_campaign_scanHeldSector, {
    [_this] call KPLIB_fnc_campaign_enterState;
    [_this] call KPLIB_fnc_core_claimAttackSlot;
}, {}, "contested"] call CBA_statemachine_fnc_addState;

[_stateMachine, KPLIB_fnc_campaign_scanHeldSector, {
    [_this] call KPLIB_fnc_campaign_enterState;
    [_this] call KPLIB_fnc_campaign_spawnDefenders;
}, {}, "defending"] call CBA_statemachine_fnc_addState;

[_stateMachine, KPLIB_fnc_campaign_scanHeldSector, {
    [_this] call KPLIB_fnc_campaign_enterState;
    [_this, true] call KPLIB_fnc_campaign_setSectorAttacked;
}, {
    [_this, false] call KPLIB_fnc_campaign_setSectorAttacked;
    [_this, DEFENDER_CLEANUP_DELAY] call KPLIB_fnc_core_releaseAttackSlot;
    [KPLIB_fnc_core_removeDefenders, [SECTOR_DEFENDERS(_this)], DEFENDER_CLEANUP_DELAY] call CBA_fnc_waitAndExecute;
}, "vulnerable"] call CBA_statemachine_fnc_addState;

[_stateMachine, {}, KPLIB_fnc_campaign_loseSector, {}, "lost"] call CBA_statemachine_fnc_addState;

[_stateMachine, {}, {
    ["KPLIB_campaign_event_sectorDefended", [SECTOR_MARKER(_this)]] call CBA_fnc_globalEvent;
}, {}, "defended"] call CBA_statemachine_fnc_addState;

[_stateMachine, "idle", "held", {
    SECTOR_MARKER(_this) in PGVAR(playerSectors, [])
}, {}, "playerOwned"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "idle", "enemy", {true}, {}, "enemyOwned"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "enemy", "held", {
    SECTOR_MARKER(_this) in PGVAR(playerSectors, [])
}, {}, "handedOver"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "enemy", "activating", {
    KPLIB_endgame isEqualTo 0
    && {SECTOR_BLUFOR_NEAR(_this) > 0}
    && {([] call KPLIB_fnc_core_getEnemyCount) < KPLIB_cap_enemySide}
}, {}, "playersApproached"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "activating", "spawning", {
    SECTOR_ELAPSED(_this) >= ([SECTOR_BLUFOR_NEAR(_this)] call KPLIB_fnc_campaign_getActivationDelay)
    && {SECTOR_BLUFOR_NEAR(_this) > 0}
    && {!(SECTOR_MARKER(_this) in PGVAR(playerSectors, []))}
}, {}, "playersStayed"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "activating", "cooldown", {
    SECTOR_ELAPSED(_this) >= ([SECTOR_BLUFOR_NEAR(_this)] call KPLIB_fnc_campaign_getActivationDelay)
}, {}, "playersLeft"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "cooldown", "enemy", {
    SECTOR_ELAPSED(_this) >= ACTIVATION_COOLDOWN
}, {}, "cooledDown"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "spawning", "active", {
    _this getVariable ["KPLIB_campaign_garrisoned", false] || {SECTOR_ELAPSED(_this) >= GARRISON_TIMEOUT}
}, {}, "garrisonSpawned"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "active", "captured", {
    KPLIB_endgame isEqualTo 0 && {SECTOR_OWNER(_this) isEqualTo KPLIB_side_player}
}, {}, "garrisonDefeated"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "active", "enemy", {
    time >= (_this getVariable ["KPLIB_campaign_despawnTime", 0])
}, {
    [_this, false] call KPLIB_fnc_campaign_setSectorActive;
    ["KPLIB_campaign_event_sectorDeactivated", [SECTOR_MARKER(_this), false]] call CBA_fnc_localEvent;
}, "playersGone"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "captured", "held", {
    SECTOR_ELAPSED(_this) >= CAPTURE_DEACTIVATION_DELAY
}, {}, "captureSettled"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "held", "enemy", {
    !(SECTOR_MARKER(_this) in PGVAR(playerSectors, []))
}, {}, "handedBack"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "held", "contested", {
    KPLIB_endgame isEqualTo 0
    && {SECTOR_OWNER(_this) isEqualTo KPLIB_side_enemy}
    && {[] call KPLIB_fnc_core_isAttackSlotFree}
}, {}, "enemyPresent"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "contested", "held", {
    SECTOR_ELAPSED(_this) >= ATTACK_CONFIRM_DELAY && {SECTOR_OWNER(_this) isNotEqualTo KPLIB_side_enemy}
}, {
    [_this] call KPLIB_fnc_core_releaseAttackSlot;
}, "enemyLeft"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "contested", "defending", {
    SECTOR_ELAPSED(_this) >= ATTACK_CONFIRM_DELAY
}, {}, "attackConfirmed"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "defending", "held", {
    SECTOR_ELAPSED(_this) >= ATTACK_DEFEND_DELAY && {SECTOR_OWNER(_this) isEqualTo KPLIB_side_player}
}, {
    [_this] call KPLIB_fnc_core_releaseAttackSlot;
    [SECTOR_DEFENDERS(_this)] call KPLIB_fnc_core_removeDefenders;
}, "attackRepelled"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "defending", "vulnerable", {
    SECTOR_ELAPSED(_this) >= ATTACK_DEFEND_DELAY
}, {}, "attackPersisted"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "vulnerable", "defended", {
    SECTOR_OWNER(_this) in [KPLIB_side_player, KPLIB_side_civilian]
}, {}, "attackDefeated"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "vulnerable", "lost", {
    KPLIB_endgame isEqualTo 0
    && {SECTOR_ELAPSED(_this) >= KPLIB_vulnerability_timer}
    && {SECTOR_OWNER(_this) isEqualTo KPLIB_side_enemy}
}, {}, "sectorOverrun"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "lost", "enemy", {true}, {}, "lossSettled"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "defended", "held", {true}, {}, "defenceSettled"] call CBA_statemachine_fnc_addTransition;

_stateMachine
