/*
    File: fn_civilian_updateCells.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Keeps a guerilla cell as a virtual group in the towns the players hold while the resistance sides with them.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _cells = GVAR(cells);

{
    if (!([_x] call KPLIB_fnc_campaign_isPlayerSector) && {!([_y, "isReal", false] call KPLIB_fnc_profile_get)}) then {
        [_y] call KPLIB_fnc_profile_remove;
    };

    if !([_y] call KPLIB_fnc_profile_exists) then {
        _cells deleteAt _x;
        GVAR(cellTimes) set [_x, CBA_missionTime];
    };
} forEach +_cells;

if (
    ([] call KPLIB_fnc_civilian_getResistanceTier) < CELL_MIN_TIER
    || {(KPLIB_side_resistance getFriend KPLIB_side_enemy) >= CELL_FRIENDLY_ABOVE}
    || {(KPLIB_side_resistance getFriend KPLIB_side_player) < CELL_FRIENDLY_ABOVE}
) exitWith {};

private _towns = ([] call KPLIB_fnc_campaign_getPlayerSectors) select {
    ([_x] call KPLIB_fnc_campaign_getSectorType) in ["city", "capital"]
    && {!(_x in _cells)}
    && {CBA_missionTime - (GVAR(cellTimes) getOrDefault [_x, -CELL_REST_TIME]) >= CELL_REST_TIME}
};

{
    private _data = createHashMapFromArray [["count", [] call KPLIB_fnc_civilian_getGuerillaGroupSize]];

    _cells set [_x, [CELL_PROFILE_TYPE, KPLIB_side_resistance, markerPos _x, [], 0, _data] call KPLIB_fnc_profile_create];
} forEach (_towns select [0, (CELL_MAX - count _cells) max 0]);
