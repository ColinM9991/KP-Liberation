/*
    File: fn_player_init.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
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

[player] joinSilent (createGroup [KPLIB_side_player, true]);

[KPLIB_fnc_player_broadcastTeamColors, TEAM_COLOR_INTERVAL] call CBA_fnc_addPerFrameHandler;

if (!KPLIB_param_highCommand && {KPLIB_param_mapMarkers}) then {
    setGroupIconsVisible [true, false];
    [KPLIB_fnc_player_updateGroupIcons, GROUP_ICON_INTERVAL] call CBA_fnc_addPerFrameHandler;
};

[] call KPLIB_fnc_player_initOptions;

[] call KPLIB_fnc_player_updateComms;
[KPLIB_fnc_player_updateComms, COMMS_INTERVAL] call CBA_fnc_addPerFrameHandler;

["KPLIB_player_event_recordRequested", [player]] call CBA_fnc_serverEvent;

[{time > 0 && {!isNull findDisplay 46}}, {[] call KPLIB_fnc_player_startIntro;}] call CBA_fnc_waitUntilAndExecute;

if (KPLIB_param_tutorial && {player isEqualTo ([] call KPLIB_fnc_command_getCommander)}) then {
    [] call KPLIB_fnc_player_startTutorial;
};
