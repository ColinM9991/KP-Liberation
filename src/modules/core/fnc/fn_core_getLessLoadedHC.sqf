/*
    File: fn_core_getLessLoadedHC.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the headless client that currently owns the fewest units.

    Parameter(s):
        _load - Expected units in this assignment [NUMBER, defaults to 1]

    Returns:
        Headless client, or objNull when none is connected [OBJECT]
*/

#include "..\defines.hpp"

params [
    ["_load", 1, [0]]
];

if (GVAR(loadFrame) isNotEqualTo diag_frameNo) then {
    private _clients = entities "HeadlessClient_F";
    private _loads = createHashMapFromArray (_clients apply {[owner _x, 0]});

    if (count _clients > 1) then {
        {
            private _owner = owner _x;

            if (_owner in _loads) then {
                _loads set [_owner, (_loads get _owner) + 1];
            };
        } forEach allUnits;
    };

    SVAR(headlessClients, _clients);
    SVAR(headlessLoads, _loads);
    SVAR(loadFrame, diag_frameNo);
};

private _clients = GVAR(headlessClients);

if (_clients isEqualTo []) exitWith {objNull};
if (count _clients isEqualTo 1) exitWith {_clients select 0};

private _loads = GVAR(headlessLoads);
private _minimum = selectMin (values _loads);
private _index = _clients findIf {(_loads getOrDefault [owner _x, -1]) isEqualTo _minimum};
private _client = [_clients, _index, objNull] call KPLIB_fnc_core_selectOrDefault;

if (!isNull _client) then {
    _loads set [owner _client, _minimum + _load];
};

_client
