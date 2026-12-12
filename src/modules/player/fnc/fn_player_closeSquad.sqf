/*
    File: fn_player_closeSquad.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Cleans up after the squad management dialog: refresh handler, map marker and camera.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _camera = GVAR(squadCamera);

[GVAR(squadHandler)] call CBA_fnc_removePerFrameHandler;

"spawn_marker" setMarkerPosLocal markers_reset;

_camera cameraEffect ["terminate", "back", "rtt"];
camDestroy _camera;
deleteVehicle GVAR(squadTarget);

SVAR(squadCamera, objNull);
SVAR(squadTarget, objNull);
SVAR(squadSelected, objNull);
