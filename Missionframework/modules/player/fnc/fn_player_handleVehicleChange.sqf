/*
    File: fn_player_handleVehicleChange.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Applies the options that depend on the vehicle of the player: view distance, sound volume and
        the switch to third person view when the player is in a vehicle the option covers.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _options = GVAR(options);
private _vehicle = objectParent player;

[] call KPLIB_fnc_player_applyViewDistance;

if (isNull _vehicle) exitWith {
    OPTIONS_FADE_TIME fadeSound 1;
};

OPTIONS_FADE_TIME fadeSound (_options get "vehicleVolume");

if (difficultyOption "thirdPersonView" != 1) exitWith {};

private _modes = [OPTIONS_THIRD_PERSON_LAND, OPTIONS_THIRD_PERSON_AIR] select (_vehicle isKindOf "Air");

if ((_options get "thirdPerson") in _modes) then {
    player switchCamera "EXTERNAL";
};
