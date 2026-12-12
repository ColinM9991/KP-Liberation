/*
    File: fn_player_startCinematic.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the cinematic camera that flies over the start base, FOBs, sectors and players. Does
        nothing while it is already running.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (GVAR(cinematicActive)) exitWith {};

showCinemaBorder true;

private _pointer = "Sign_Arrow_Blue_F" createVehicleLocal [0, 0, 0];
private _camera = "camera" camCreate [0, 0, 0];

_pointer hideObject true;
_camera camSetTarget _pointer;
_camera cameraEffect ["internal", "back"];
_camera camCommit 0;

SVAR(cinematicActive, true);
SVAR(cinematicCamera, _camera);
SVAR(cinematicPointer, _pointer);

[] call KPLIB_fnc_player_nextCinematicShot;
