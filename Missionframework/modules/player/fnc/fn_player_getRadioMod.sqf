/*
    File: fn_player_getRadioMod.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns which supported radio mod is loaded.

    Parameter(s):
        None

    Returns:
        Radio mod, "tfar", "acre" or "" [STRING]
*/

#include "..\defines.hpp"


if (isClass (configFile >> "CfgPatches" >> "tfar_core") || {isClass (configFile >> "CfgPatches" >> "task_force_radio")}) exitWith {RADIO_TFAR};

if (isClass (configFile >> "CfgPatches" >> "acre_api")) exitWith {RADIO_ACRE};

RADIO_NONE
