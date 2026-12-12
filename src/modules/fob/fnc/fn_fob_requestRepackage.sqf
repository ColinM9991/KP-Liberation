/*
    File: fn_fob_requestRepackage.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Asks the server to repackage the FOB nearest to the player into a FOB box or a FOB truck.

    Parameter(s):
        _asTruck - Repackage into a truck instead of a box [BOOL, defaults to false]

    Returns:
        Nothing
*/

params [
    ["_asTruck", false, [false]]
];

closeDialog 0;

private _fob = [] call KPLIB_fnc_fob_getNearest;

if (_fob isEqualTo []) exitWith {};

["KPLIB_fob_event_repackageRequested", [_fob, _asTruck, player]] call CBA_fnc_serverEvent;
