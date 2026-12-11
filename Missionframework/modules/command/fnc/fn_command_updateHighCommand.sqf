/*
    File: fn_command_updateHighCommand.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Hands high command to the current commander and keeps the list of commanded groups up to date:
        every player side group with a living member, except the group of the commander and the support module groups.

    Parameter(s):
        _arguments - Unused [ANY]
        _handle - Handle of the per frame handler [NUMBER]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params ["", "_handle"];

if (KPLIB_endgame > 0) exitWith {
    [_handle] call CBA_fnc_removePerFrameHandler;
};

private _commander = [] call KPLIB_fnc_command_getCommander;

if !(alive _commander) exitWith {};

private _module = GVAR(highCommandModule);
private _previousCommander = GVAR(highCommander);

if !(_commander in (synchronizedObjects _module)) then {
    {
        _previousCommander hcRemoveGroup _x;
    } forEach (hcAllGroups _previousCommander);

    _module synchronizeObjectsRemove [_previousCommander];
    _module synchronizeObjectsAdd [_commander];

    SVAR(highCommander, _commander);
};

private _isCommandable = {
    private _units = units _this;

    (_units findIf {alive _x}) isNotEqualTo -1
    && {!(_commander in _units)}
    && {(_units findIf {ZEUS_SUPPORT_HQ_NAME in (str _x)}) isEqualTo -1}
};

private _commanded = hcAllGroups _commander;

{
    _commander hcRemoveGroup _x;
} forEach (_commanded select {!(_x call _isCommandable)});

{
    _commander hcSetGroup [_x];
} forEach (allGroups select {
    side _x isEqualTo KPLIB_side_player && {!(_x in _commanded)} && {_x call _isCommandable}
});

if (KPLIB_highcommand_debug) then {
    [format ["Commander %1 commands %2 groups", name _commander, count (hcAllGroups _commander)], "HIGHCOMMAND"] call KPLIB_fnc_core_log;
};
