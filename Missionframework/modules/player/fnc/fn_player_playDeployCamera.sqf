/*
    File: fn_player_playDeployCamera.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the deploy info and, if the deploy cinematic is enabled, flies a camera from high above
        down to the player.

    Parameter(s):
        _place - Name of the place the player deployed to [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_place", "", [""]]
];

if (!KPLIB_param_deployCinematic) exitWith {
    [_place] call KPLIB_fnc_player_showDeployInfo;
};

private _camera = "camera" camCreate DEPLOY_CAMERA_START;

camUseNVG false;
showCinemaBorder false;
_camera cameraEffect ["internal", "front"];
_camera camSetTarget player;
_camera camSetRelPos DEPLOY_CAMERA_START;
_camera camCommit 0;

[KPLIB_fnc_player_showDeployInfo, [_place], DEPLOY_INFO_DELAY] call CBA_fnc_waitAndExecute;
[_camera, DEPLOY_CAMERA_PATH] call KPLIB_fnc_player_moveDeployCamera;
