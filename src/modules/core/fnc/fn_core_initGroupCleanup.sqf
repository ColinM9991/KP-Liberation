/*
    File: fn_core_initGroupCleanup.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks every group that becomes local to this machine to be deleted once it is empty.

    Parameter(s):
        None

    Returns:
        Nothing
*/

["GroupCreated", {
    params ["_group"];

    _group addEventHandler ["Local", {
        params ["_group", "_isLocal"];

        if (_isLocal) then {
            [_group] call KPLIB_fnc_core_flagGroupCleanup;
        };
    }];

    if (local _group) then {
        [_group] call KPLIB_fnc_core_flagGroupCleanup;
    };
}] call KPLIB_fnc_core_addMissionEventHandler;
