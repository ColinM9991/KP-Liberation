/*
    File: fn_civilian_addHealAction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_civilian_event_woundedSpawned handler on clients. With ACE, adds the action that
        treats a wounded civilian with a bandage of the player.

    Parameter(s):
        _civilian - Wounded civilian [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_civilian", objNull, [objNull]]
];

if (!KPLIB_ace || {isNull _civilian}) exitWith {};

_civilian addAction [
    format ["<t color='#FF0000'>%1</t>", localize "STR_CR_ACE_ACTION"],
    {
        params ["_target", "_caller"];

        private _bandages = WOUNDED_BANDAGES arrayIntersect ((vestItems _caller) + (uniformItems _caller) + (backpackItems _caller));

        if (_bandages isEqualTo []) exitWith {
            hint localize "STR_CR_ACE_ACTION_FAIL";

            [{
                hintSilent "";
            }, [], 3] call CBA_fnc_waitAndExecute;
        };

        _caller removeItem (selectRandom _bandages);
        _target setDamage 0;
    },
    nil,
    1.5,
    true,
    true,
    "",
    "(damage _target) >= 0.5",
    3
];
