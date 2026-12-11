/*
    File: fn_player_closeDeploy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Cleans up after the deploy dialog closed: removes the preview camera, checks the gear against
        the arsenal preset, shows the mobile respawn cooldown and waits for the next time the dialog
        is needed. Does nothing when the clean up already ran.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _camera = GVAR(deployCamera);

if (isNull _camera) exitWith {};

_camera cameraEffect ["Terminate", "back"];
camDestroy _camera;
deleteVehicle GVAR(deployTarget);
camUseNVG false;
"spawn_marker" setMarkerPosLocal markers_reset;

SVAR(deployCamera, objNull);

if (KPLIB_param_useArsenalPreset) then {
    [GVAR(deployBackpack)] call KPLIB_fnc_player_checkGear;
};

private _cooldown = GVAR(mobileRespawnTime) - time;

if (KPLIB_param_mobileRespawn && {_cooldown > 0}) then {
    [format [localize "STR_RESPAWN_COOLDOWN_HINT", ceil (_cooldown / 60)], DEPLOY_COOLDOWN_HINT_DURATION] call KPLIB_fnc_core_showHint;
};

[] call KPLIB_fnc_player_awaitDeploy;
