/*
    File: fn_core_initRevive.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Runs the BI revive init again when it did not take effect for this machine, as the revive
        parameters are only known after the settings are applied.

    Parameter(s):
        None

    Returns:
        Nothing
*/

if (bis_reviveParam_mode isEqualTo 0) exitWith {};

if (isDedicated || {isNil {player getVariable "bis_revive_ehHandleHeal"}}) then {
    [] call BIS_fnc_reviveInit;
};
