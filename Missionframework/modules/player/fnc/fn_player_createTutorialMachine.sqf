/*
    File: fn_player_createTutorialMachine.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the state machine of the commander tutorial. It checks the tutorial once per
        TUTORIAL_INTERVAL: an offer to play it, then one path for the first FOB and one for the first
        factory, each a chain of tasks, until both are done.

    Parameter(s):
        None

    Returns:
        State machine [LOCATION]
*/

#include "..\defines.hpp"

private _stateMachine = [{
    if (CBA_missionTime < GVAR(tutorialNextTick)) exitWith {[]};

    SVAR(tutorialNextTick, CBA_missionTime + TUTORIAL_INTERVAL);

    [GVAR(tutorial)]
}] call CBA_statemachine_fnc_create;

private _enter = {
    [_this, _thisState] call KPLIB_fnc_player_enterTutorialState;
};

{
    [_stateMachine, {}, _enter, {}, _x] call CBA_statemachine_fnc_addState;
} forEach [
    "waiting", "arrived", "offered", "declined", "hub", "finished",
    "deliverFob", "buildFobStorage", "awaitCrates",
    "findFactory", "captureFactory", "secureFactory", "buildFactoryStorage", "startProduction"
];

{
    [_stateMachine, KPLIB_fnc_player_updateTutorialTasks, _enter, {}, _x] call CBA_statemachine_fnc_addState;
} forEach ["storeCrates", "careForPeople"];

[_stateMachine, "waiting", "arrived", {
    missionNamespace getVariable ["KPLIB_saveLoaded", false]
    && {alive player}
    && {(([startbase] + ([] call KPLIB_fnc_fob_getFobs)) findIf {_x distance2D player < KPLIB_range_fob}) > -1}
}, {}, "deployed"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "arrived", "finished", {
    ([] call KPLIB_fnc_player_getTutorialPaths) isEqualTo []
}, {}, "nothingToTeach"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "arrived", "offered", {
    CBA_missionTime >= (_this getVariable "readyAt")
}, {}, "settled"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "offered", "declined", {
    !(_this getVariable ["accepted", true])
}, {}, "offerDeclined"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "offered", "hub", {
    _this getVariable ["accepted", false]
}, {
    ["KPLIB_Tasks_Tutorial_Main", "", "whiteboard", objNull, false] call KPLIB_fnc_player_createTutorialTask;
}, "offerAccepted"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "hub", "finished", {
    ([] call KPLIB_fnc_player_getTutorialPaths) isEqualTo []
}, {}, "pathsCompleted"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "hub", "deliverFob", {
    "fob" in ([] call KPLIB_fnc_player_getTutorialPaths)
}, {}, "fobPathOpen"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "hub", "findFactory", {
    "factory" in ([] call KPLIB_fnc_player_getTutorialPaths)
}, {}, "factoryPathOpen"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "deliverFob", "buildFobStorage", {
    ([] call KPLIB_fnc_fob_getFobs) isNotEqualTo []
}, {
    [TUTORIAL_DELIVERY_TASK, "SUCCEEDED"] call BIS_fnc_taskSetState;
}, "fobBuilt"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "buildFobStorage", "awaitCrates", {
    ([([] call KPLIB_fnc_fob_getFobs) param [0, []]] call KPLIB_fnc_resources_getFobStorages) isNotEqualTo []
}, {
    ["KPLIB_Tasks_Tutorial_Fob_02", "SUCCEEDED"] call BIS_fnc_taskSetState;
}, "fobStorageBuilt"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "awaitCrates", "storeCrates", {
    count (missionNamespace getVariable ["KPLIB_startCrates", []]) >= TUTORIAL_START_CRATES
}, {}, "cratesDropped"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "storeCrates", "hub", {
    (_this getVariable "pending") isEqualTo []
}, {
    ["KPLIB_Tasks_Tutorial_Fob_03", "SUCCEEDED", false] call BIS_fnc_taskSetState;
    ["KPLIB_Tasks_Tutorial_Fob", "SUCCEEDED"] call BIS_fnc_taskSetState;
}, "cratesStored"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "findFactory", "captureFactory", {
    ((_this getVariable "factories") arrayIntersect ([] call KPLIB_fnc_campaign_getActiveSectors)) isNotEqualTo []
}, {}, "factoryActivated"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "captureFactory", "secureFactory", {
    (_this getVariable "factory") in ([] call KPLIB_fnc_campaign_getPlayerSectors)
}, {
    ["KPLIB_Tasks_Tutorial_Sector_02", "SUCCEEDED"] call BIS_fnc_taskSetState;
}, "factoryCaptured"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "secureFactory", "careForPeople", {
    CBA_missionTime >= (_this getVariable "readyAt")
}, {}, "factorySecured"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "careForPeople", "buildFactoryStorage", {
    (_this getVariable "pending") isEqualTo []
}, {
    ["KPLIB_Tasks_Tutorial_Sector_03", "SUCCEEDED"] call BIS_fnc_taskSetState;
}, "peopleCaredFor"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "buildFactoryStorage", "startProduction", {
    !isNull ([_this getVariable "factory"] call KPLIB_fnc_resources_getSectorStorage)
}, {
    ["KPLIB_Tasks_Tutorial_Sector_04", "SUCCEEDED"] call BIS_fnc_taskSetState;
}, "factoryStorageBuilt"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "startProduction", "hub", {
    [_this getVariable "factory"] call KPLIB_fnc_resources_isProducing
}, {
    ["KPLIB_Tasks_Tutorial_Sector_05", "SUCCEEDED", false] call BIS_fnc_taskSetState;
    ["KPLIB_Tasks_Tutorial_Sector", "SUCCEEDED"] call BIS_fnc_taskSetState;
}, "productionStarted"] call CBA_statemachine_fnc_addTransition;

_stateMachine
