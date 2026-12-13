/*
    File: fn_player_init.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets up the local player once the server is ready.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

[] call KPLIB_fnc_player_initArsenal;

if (KPLIB_param_useArsenalPreset) then {
    private _checkGear = {
        [GVAR(arsenalBackpack)] call KPLIB_fnc_player_checkGear;
    };

    [missionNamespace, "arsenalClosed", _checkGear] call BIS_fnc_addScriptedEventHandler;
    ["ace_arsenal_displayClosed", _checkGear] call CBA_fnc_addEventHandler;
};

[] call KPLIB_fnc_player_updateState;
[KPLIB_fnc_player_updateState, STATE_INTERVAL] call CBA_fnc_addPerFrameHandler;

player addEventHandler ["HandleRating", {
    params ["", "_rating"];

    if (_rating < 0) then {0};
}];

player addEventHandler ["Killed", {
    params ["_unit"];

    _unit connectTerminalToUAV objNull;

    if (!isNull objectParent _unit) then {
        moveOut _unit;
    };
}];

[player] joinSilent (createGroup [KPLIB_side_player, true]);

[KPLIB_fnc_player_broadcastTeamColors, TEAM_COLOR_INTERVAL] call CBA_fnc_addPerFrameHandler;

if (!KPLIB_param_highCommand && {KPLIB_param_mapMarkers}) then {
    setGroupIconsVisible [true, false];
    SVAR(groupIconHandle, -1);

    ["GroupDeleted", {
        params ["_group"];

        private _iconed = GVAR(iconedGroups);
        private _index = _iconed find _group;

        if (_index isNotEqualTo -1) then {
            _iconed deleteAt _index;
        };
    }] call KPLIB_fnc_core_addMissionEventHandler;

    ["visibleMap", {
        params ["", "_isVisible"];

        private _handle = GVAR(groupIconHandle);

        if (!_isVisible) exitWith {
            [_handle] call CBA_fnc_removePerFrameHandler;
            SVAR(groupIconHandle, -1);
        };

        if (_handle isNotEqualTo -1) exitWith {};

        [] call KPLIB_fnc_player_updateGroupIcons;
        _handle = [KPLIB_fnc_player_updateGroupIcons, GROUP_ICON_INTERVAL] call CBA_fnc_addPerFrameHandler;
        SVAR(groupIconHandle, _handle);
    }] call CBA_fnc_addPlayerEventHandler;
};

[] call KPLIB_fnc_player_initOptions;

[] call KPLIB_fnc_player_updateComms;
["leader", {[] call KPLIB_fnc_player_updateComms;}] call CBA_fnc_addPlayerEventHandler;
["group", {[] call KPLIB_fnc_player_updateComms;}] call CBA_fnc_addPlayerEventHandler;
["visibleMap", {
    params ["", "_isVisible"];

    if (_isVisible) then {
        [] call KPLIB_fnc_player_updateComms;
    };
}] call CBA_fnc_addPlayerEventHandler;

["KPLIB_player_event_recordRequested", [player]] call CBA_fnc_serverEvent;

[{time > 0 && {!isNull findDisplay 46}}, {[] call KPLIB_fnc_player_startIntro;}] call CBA_fnc_waitUntilAndExecute;

if (KPLIB_param_tutorial && {player isEqualTo ([] call KPLIB_fnc_command_getCommander)}) then {
    [] call KPLIB_fnc_player_startTutorial;
};
