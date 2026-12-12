/*
    File: fn_civilian_updateAmbushSectors.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Keeps the list of player towns with players in them while the civilians are hostile. A town
        that players enter may get an ambush, unless it was liberated only a short while ago.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _playerSectors = [] call KPLIB_fnc_campaign_getPlayerSectors;
private _hostile = ([] call KPLIB_fnc_civilian_getReputation) <= REPUTATION_HOSTILE;
private _current = PGVAR(ambushSectors, []);
private _sectors = _current select {_hostile && {_x in _playerSectors}};
private _ambushed = [];

if (_hostile) then {
    {
        private _present = ([markerPos _x, KPLIB_range_sectorActivation, KPLIB_side_player] call KPLIB_fnc_core_getUnitsCount) > 0;
        private _blocked = _x in GVAR(blockedSectors);

        if (_blocked && {!_present} && {CBA_missionTime > (GVAR(blockedSectors) get _x) + AMBUSH_BLOCK_TIME}) then {
            GVAR(blockedSectors) deleteAt _x;
        };

        if (!_present) then {
            _sectors = _sectors - [_x];
            continue;
        };

        if (_blocked || {_x in _sectors}) then {continue};

        _sectors pushBack _x;

        if ((random 100) <= KPLIB_resistance_ambush_chance) then {
            _ambushed pushBack _x;
        };
    } forEach ((KPLIB_sectors_city + KPLIB_sectors_capital) select {_x in _playerSectors});
};

if (_sectors isNotEqualTo _current) then {
    PSVAR(ambushSectors, _sectors);
};

{
    private _ieds = round (([] call KPLIB_fnc_civilian_getReputationTier) * KPLIB_param_difficulty);
    private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

    if (isNull _headlessClient) then {
        ["KPLIB_civilian_event_ambushRequested", [_x, _ieds]] call CBA_fnc_localEvent;
    } else {
        ["KPLIB_civilian_event_ambushRequested", [_x, _ieds], _headlessClient] call CBA_fnc_targetEvent;
    };
} forEach _ambushed;
