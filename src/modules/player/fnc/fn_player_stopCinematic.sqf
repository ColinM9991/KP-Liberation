/*
    File: fn_player_stopCinematic.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Stops the cinematic camera and gives the view back to the player.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (!GVAR(cinematicActive)) exitWith {};

private _camera = GVAR(cinematicCamera);

_camera cameraEffect ["Terminate", "back"];
camDestroy _camera;
deleteVehicle GVAR(cinematicPointer);
camUseNVG false;

SVAR(cinematicActive, false);
SVAR(cinematicCamera, objNull);
