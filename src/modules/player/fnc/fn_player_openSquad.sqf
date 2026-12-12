/*
    File: fn_player_openSquad.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the squad management dialog with a live camera on the selected squad member.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

createDialog "liberation_squad";

private _display = findDisplay SQUAD_IDD;
private _target = "Sign_Sphere100cm_F" createVehicleLocal [0, 0, 0];
hideObject _target;

private _camera = "camera" camCreate (ASLToAGL (getPosASL player));
_camera cameraEffect ["internal", "back", "rtt"];
_camera camSetTarget _target;
_camera camCommit 0;
"rtt" setPiPEffect [0];

SVAR(squadCamera, _camera);
SVAR(squadTarget, _target);
SVAR(squadMembers, []);
SVAR(squadSelected, objNull);
SVAR(squadView, []);
SVAR(squadAction, "");

(_display displayCtrl SQUAD_IDC_LIST) ctrlAddEventHandler ["LBSelChanged", {
    [] call KPLIB_fnc_player_showSquadMember;
}];
_display displayAddEventHandler ["Unload", {
    [] call KPLIB_fnc_player_closeSquad;
}];

[] call KPLIB_fnc_player_updateSquad;

private _handler = [{
    [] call KPLIB_fnc_player_updateSquad;
}, SQUAD_REFRESH_INTERVAL] call CBA_fnc_addPerFrameHandler;
SVAR(squadHandler, _handler);
