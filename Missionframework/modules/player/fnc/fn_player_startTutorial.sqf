/*
    File: fn_player_startTutorial.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the commander tutorial: a state machine that walks the commander through the first
        FOB and the first factory with tasks.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _tutorial = [] call CBA_fnc_createNamespace;
_tutorial setVariable ["readyAt", 0];
_tutorial setVariable ["factories", []];
_tutorial setVariable ["factory", ""];
_tutorial setVariable ["pending", []];

SVAR(tutorial, _tutorial);
SVAR(tutorialNextTick, 0);

private _stateMachine = [] call KPLIB_fnc_player_createTutorialMachine;
SVAR(tutorialMachine, _stateMachine);
