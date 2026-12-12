/*
    File: fn_command_createSupportModules.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the support requester and artillery provider modules of the BI support framework and
        publishes them, so the units that may call support can be linked to them.

    Parameter(s):
        None

    Returns:
        Nothing
*/

if (KPLIB_param_supportModule isEqualTo 0) exitWith {};

["Creating modules", "SUPPORTMODULES"] call KPLIB_fnc_core_log;

private _group = createGroup sideLogic;
KPLIB_param_supportModule_req = _group createUnit ["SupportRequester", [0, 0, 0], [], 0, "NONE"];
KPLIB_param_supportModule_arty = _group createUnit ["SupportProvider_Artillery", [0, 0, 0], [], 0, "NONE"];

{
    [KPLIB_param_supportModule_req, _x, -1] call BIS_fnc_limitSupport;
} forEach ["Artillery", "CAS_Heli", "CAS_Bombing", "UAV", "Drop", "Transport"];

publicVariable "KPLIB_param_supportModule_req";
publicVariable "KPLIB_param_supportModule_arty";

[KPLIB_param_supportModule_req] spawn BIS_fnc_moduleSupportsInitRequester;
[KPLIB_param_supportModule_arty] spawn BIS_fnc_moduleSupportsInitProvider;

[{!isNil "BIS_SUPP_HQ_WEST" && {!isNil "BIS_SUPP_HQ_EAST"} && {!isNil "BIS_SUPP_HQ_GUER"}}, {
    {
        hideObjectGlobal _x;
    } forEach [BIS_SUPP_HQ_WEST, BIS_SUPP_HQ_EAST, BIS_SUPP_HQ_GUER];
}] call CBA_fnc_waitUntilAndExecute;
