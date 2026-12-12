/*
    File: fn_player_getCinematicPositions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Collects the places the cinematic camera can show next: the start base, FOBs, active or random
        sectors and players in the field.

    Parameter(s):
        None

    Returns:
        Positions [ARRAY]
*/

#include "..\defines.hpp"

private _positions = [getPosATL startbase];
private _fobs = [] call KPLIB_fnc_fob_getFobs;
private _sectors = [] call KPLIB_fnc_campaign_getActiveSectors;

if (_sectors isEqualTo []) then {
    _sectors = KPLIB_sectors_all;
};

if (_fobs isNotEqualTo []) then {
    for "_i" from 1 to CINEMATIC_FOB_SHOTS do {
        _positions pushBack selectRandom _fobs;
    };
};

for "_i" from 1 to CINEMATIC_SECTOR_SHOTS do {
    _positions pushBack markerPos selectRandom _sectors;
};

if (KPLIB_endgame == 0) then {
    private _players = allPlayers select {
        alive _x && {(_x distance markerPos KPLIB_respawn_marker) > CINEMATIC_RESPAWN_RADIUS}
    };

    if (_players isNotEqualTo []) then {
        for "_i" from 1 to CINEMATIC_PLAYER_SHOTS do {
            _positions pushBack getPosATL selectRandom _players;
        };
    };
};

_positions
