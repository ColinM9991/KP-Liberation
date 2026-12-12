/*
    File: fn_enemy_updateGarrisons.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lets weakened enemy garrisons recover over time and hands arrived transfers to their sector.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _active = [] call KPLIB_fnc_campaign_getActiveSectors;
private _recovery = GARRISON_RECOVERY_RATE * (GARRISON_UPDATE_INTERVAL / 60) * (0.5 + (([] call KPLIB_fnc_enemy_getReadiness) min 100) / 100);
private _records = GVAR(garrisonRecords);

{
    if (!(_x in _active)) then {
        private _record = _records get _x;
        private _factor = (_record select 0) + _recovery;

        if (_factor >= 1) then {
            _records deleteAt _x;
        } else {
            _record set [0, _factor];
        };
    };
} forEach (keys _records);

private _transfers = GVAR(transfers) select {[_x] call KPLIB_fnc_profile_exists};

SVAR(transfers, _transfers);

{
    private _data = [_x, "data", createHashMap] call KPLIB_fnc_profile_get;
    private _position = [_x, "position", [0, 0, 0]] call KPLIB_fnc_profile_get;

    if (
        !([_x, "isReal", false] call KPLIB_fnc_profile_get)
        && {(_position distance2D (_data getOrDefault ["destination", [0, 0, 0]])) < TRANSFER_ARRIVAL_RANGE}
    ) then {
        [_x] call KPLIB_fnc_enemy_completeTransfer;
    };
} forEach +_transfers;
