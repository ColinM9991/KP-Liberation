/*
    File: fn_player_enterTutorialState.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets up a step of the commander tutorial when its state is entered: the tasks of the step
        and what the step has to remember.

    Parameter(s):
        _tutorial - Tutorial namespace [LOCATION, defaults to locationNull]
        _state - State that was entered [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_tutorial", locationNull, [locationNull]],
    ["_state", "", [""]]
];

switch (_state) do {
    case "arrived": {
        private _delay = [TUTORIAL_OFFER_DELAY, TUTORIAL_OFFER_DELAY_CINEMATIC] select KPLIB_param_deployCinematic;

        _tutorial setVariable ["readyAt", CBA_missionTime + _delay];
    };
    case "offered": {
        _tutorial spawn {
            private _accepted = [
                localize "STR_TUTORIAL_DIALOG_TEXT_START", localize "STR_TUTORIAL_DIALOG_TITLE", true, true, nil, false, false
            ] call BIS_fnc_guiMessage;

            _this setVariable ["accepted", _accepted];
        };
    };
    case "deliverFob": {
        private _class = [KPLIB_b_fobBox, KPLIB_b_fobTruck] select KPLIB_param_fobVehicle;
        private _carriers = base_boxspawn nearObjects [_class, TUTORIAL_FOB_BOX_RADIUS];
        private _destination = objNull;

        if (_carriers isNotEqualTo []) then {
            _destination = [_carriers select 0, true];
        };

        ["KPLIB_Tasks_Tutorial_Fob", "KPLIB_Tasks_Tutorial_Main", "whiteboard", objNull, false] call KPLIB_fnc_player_createTutorialTask;
        [TUTORIAL_DELIVERY_TASK, "KPLIB_Tasks_Tutorial_Fob", ["container", "car"] select KPLIB_param_fobVehicle, _destination] call KPLIB_fnc_player_createTutorialTask;
    };
    case "buildFobStorage": {
        ["KPLIB_Tasks_Tutorial_Fob_02", "KPLIB_Tasks_Tutorial_Fob", "box"] call KPLIB_fnc_player_createTutorialTask;
    };
    case "storeCrates": {
        private _pending = [];

        ["KPLIB_Tasks_Tutorial_Fob_03", "KPLIB_Tasks_Tutorial_Fob", "download"] call KPLIB_fnc_player_createTutorialTask;

        {
            private _task = format ["KPLIB_Tasks_Tutorial_Fob_03_%1", _forEachIndex];

            [_task, "KPLIB_Tasks_Tutorial_Fob_03", "default", [_x, true], false, localize "STR_TUTORIAL_CRATE"] call KPLIB_fnc_player_createTutorialTask;
            _pending pushBack [_task, _x, "crate"];
        } forEach (([] call KPLIB_fnc_resources_getStartCrates) select {!isNull _x});

        _tutorial setVariable ["pending", _pending];
    };
    case "findFactory": {
        private _factories = (KPLIB_sectors_factory apply {[markerPos _x distance2D player, _x]}) select {(_x select 0) < TUTORIAL_FACTORY_RADIUS};
        _factories sort true;
        _factories = (_factories select [0, TUTORIAL_FACTORY_COUNT]) apply {_x select 1};

        ["KPLIB_Tasks_Tutorial_Sector", "KPLIB_Tasks_Tutorial_Main", "whiteboard", objNull, false] call KPLIB_fnc_player_createTutorialTask;
        ["KPLIB_Tasks_Tutorial_Sector_01", "KPLIB_Tasks_Tutorial_Sector", "map"] call KPLIB_fnc_player_createTutorialTask;

        {
            [
                format ["KPLIB_Tasks_Tutorial_Sector_01_%1", _forEachIndex], "KPLIB_Tasks_Tutorial_Sector_01", "default",
                markerPos _x, false, localize "STR_PRODUCTION_FACTORY"
            ] call KPLIB_fnc_player_createTutorialTask;
        } forEach _factories;

        _tutorial setVariable ["factories", _factories];
    };
    case "captureFactory": {
        private _factories = _tutorial getVariable "factories";
        private _factory = (_factories arrayIntersect ([] call KPLIB_fnc_campaign_getActiveSectors)) select 0;

        {
            [format ["KPLIB_Tasks_Tutorial_Sector_01_%1", _forEachIndex], "SUCCEEDED", false] call BIS_fnc_taskSetState;
        } forEach _factories;
        ["KPLIB_Tasks_Tutorial_Sector_01", "SUCCEEDED"] call BIS_fnc_taskSetState;

        _tutorial setVariable ["factory", _factory];
        ["KPLIB_Tasks_Tutorial_Sector_02", "KPLIB_Tasks_Tutorial_Sector", "attack", markerPos _factory] call KPLIB_fnc_player_createTutorialTask;
    };
    case "secureFactory": {
        _tutorial setVariable ["readyAt", CBA_missionTime + TUTORIAL_CARE_DELAY];
    };
    case "careForPeople": {
        private _position = markerPos (_tutorial getVariable "factory");
        private _prisoners = allUnits select {captive _x && {_x distance2D _position < TUTORIAL_PRISONER_RADIUS}};
        private _wounded = [];
        private _pending = [];

        {
            _wounded append (((markerPos _x) nearEntities ["Man", TUTORIAL_WOUNDED_RADIUS]) select {damage _x > TUTORIAL_WOUNDED_DAMAGE});
        } forEach (allMapMarkers select {_x find "wounded_marker_" == 0});

        ["KPLIB_Tasks_Tutorial_Sector_03", "KPLIB_Tasks_Tutorial_Sector", "search"] call KPLIB_fnc_player_createTutorialTask;

        {
            private _task = format ["KPLIB_Tasks_Tutorial_Sector_03_pow_%1", _forEachIndex];

            [_task, "KPLIB_Tasks_Tutorial_Sector_03", "danger", [_x, true], false, localize "STR_TUTORIAL_SOLDIER"] call KPLIB_fnc_player_createTutorialTask;
            _pending pushBack [_task, _x, "prisoner"];
        } forEach _prisoners;

        {
            private _task = format ["KPLIB_Tasks_Tutorial_Sector_03_civ_%1", _forEachIndex];

            [_task, "KPLIB_Tasks_Tutorial_Sector_03", "heal", [_x, true], false, localize "STR_TUTORIAL_CIVILIAN"] call KPLIB_fnc_player_createTutorialTask;
            _pending pushBack [_task, _x, "wounded"];
        } forEach _wounded;

        _tutorial setVariable ["pending", _pending];
    };
    case "buildFactoryStorage": {
        ["KPLIB_Tasks_Tutorial_Sector_04", "KPLIB_Tasks_Tutorial_Sector", "box", markerPos (_tutorial getVariable "factory")] call KPLIB_fnc_player_createTutorialTask;
    };
    case "startProduction": {
        ["KPLIB_Tasks_Tutorial_Sector_05", "KPLIB_Tasks_Tutorial_Sector", "use", markerPos (_tutorial getVariable "factory")] call KPLIB_fnc_player_createTutorialTask;
    };
    case "finished": {
        if (["KPLIB_Tasks_Tutorial_Main"] call BIS_fnc_taskExists) then {
            ["KPLIB_Tasks_Tutorial_Main", "SUCCEEDED"] call BIS_fnc_taskSetState;

            [{
                [
                    localize "STR_TUTORIAL_DIALOG_TEXT_END", localize "STR_TUTORIAL_DIALOG_TITLE", true, false, nil, false, false
                ] spawn BIS_fnc_guiMessage;
            }, [], TUTORIAL_END_DIALOG_DELAY] call CBA_fnc_waitAndExecute;
        };
    };
};

if (_state in ["declined", "finished"]) then {
    [{
        [GVAR(tutorialMachine)] call CBA_statemachine_fnc_delete;
        GVAR(tutorial) call CBA_fnc_deleteNamespace;
    }] call CBA_fnc_execNextFrame;
};
