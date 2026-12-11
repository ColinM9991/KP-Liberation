/*
    File: fn_campaign_recordKill.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        EntityKilled handler on the server. Counts the kill in the campaign statistics.

    Parameter(s):
        _unit - Killed unit or vehicle [OBJECT, defaults to objNull]
        _killer - Killer [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_unit", objNull, [objNull]],
    ["_killer", objNull, [objNull]]
];

if !(missionNamespace getVariable ["KPLIB_saveLoaded", false]) exitWith {};

private _byPlayerSide = side _killer isEqualTo KPLIB_side_player;
private _byPlayer = isPlayer _killer;
private _count = {
    missionNamespace setVariable [_this, (missionNamespace getVariable [_this, 0]) + 1];
};

if (isPlayer _unit) then {
    "stats_player_deaths" call _count;
};

if !(_unit isKindOf "Man") exitWith {
    private _type = typeOf _unit;

    switch (true) do {
        case (toLower _type in KPLIB_o_allVeh_classes): {
            "stats_opfor_vehicles_killed" call _count;
            if (_byPlayer) then {"stats_opfor_vehicles_killed_by_players" call _count;};
        };
        case (_type in KPLIB_c_vehicles): {
            "stats_civilian_vehicles_killed" call _count;
            if (_byPlayer) then {"stats_civilian_vehicles_killed_by_players" call _count;};
        };
        default {
            "stats_blufor_vehicles_killed" call _count;
        };
    };
};

switch (side group _unit) do {
    case KPLIB_side_enemy: {
        if (_byPlayerSide) then {"stats_opfor_soldiers_killed" call _count;};
        if (_byPlayer) then {"stats_opfor_killed_by_players" call _count;};
    };
    case KPLIB_side_player: {
        "stats_blufor_soldiers_killed" call _count;
        if (_byPlayerSide) then {"stats_blufor_teamkills" call _count;};
    };
    case KPLIB_side_resistance: {
        "stats_resistance_killed" call _count;
        if (_byPlayer && {_byPlayerSide} && {(KPLIB_side_player getFriend KPLIB_side_resistance) >= 0.6}) then {
            "stats_resistance_teamkills" call _count;
            "stats_resistance_teamkills_by_players" call _count;
        };
    };
    case KPLIB_side_civilian: {
        if (_byPlayer && {_byPlayerSide}) then {
            "stats_civilians_killed" call _count;
            "stats_civilians_killed_by_players" call _count;
        };
    };
};
