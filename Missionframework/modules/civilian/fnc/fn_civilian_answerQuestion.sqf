/*
    File: fn_civilian_answerQuestion.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_civilian_event_questioned handler on the server. A civilian answers a player by how the
        town sees the players: a friendly town often points out the nearest enemy group, a neutral one
        rarely does, and a hostile one may send the players the wrong way. A town gives one lead per cooldown.

    Parameter(s):
        _civilian - Civilian who was asked [OBJECT, defaults to objNull]
        _player - Player who asked [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_civilian", objNull, [objNull]],
    ["_player", objNull, [objNull]]
];

if (
    !alive _civilian
    || {isNull _player}
    || {(_player distance _civilian) > 2 * QUESTION_RANGE}
    || {_civilian getVariable ["KPLIB_civilian_questioned", false]}
) exitWith {};

_civilian setVariable ["KPLIB_civilian_questioned", true, true];

private _position = getPos _civilian;
private _town = [_position] call KPLIB_fnc_civilian_getTown;
private _reputation = [_town] call KPLIB_fnc_civilian_getReputation;
private _area = [_town, mapGridPosition _position] select (_town isEqualTo "");
private _answer = {
    ["KPLIB_civilian_event_message", [_this, [name _civilian]], _player] call CBA_fnc_targetEvent;
};

if (CBA_missionTime < (GVAR(questionedTowns) getOrDefault [_area, 0])) exitWith {
    "STR_CIV_ANSWER_NOTHING" call _answer;
};

if (_reputation <= REPUTATION_HOSTILE) exitWith {
    if ((random 100) >= QUESTION_LIE_CHANCE) exitWith {
        "STR_CIV_ANSWER_REFUSE" call _answer;
    };

    GVAR(questionedTowns) set [_area, CBA_missionTime + QUESTION_COOLDOWN];
    [_position getPos [QUESTION_LIE_MIN_DISTANCE + random QUESTION_LIE_SPREAD, random 360]] call KPLIB_fnc_civilian_markTip;
    "STR_CIV_ANSWER_TIP" call _answer;
};

private _chance = [QUESTION_TIP_CHANCE_NEUTRAL, QUESTION_TIP_CHANCE_FRIENDLY] select (_reputation >= REPUTATION_FRIENDLY);
private _enemies = (allGroups select {
    (side _x) isEqualTo KPLIB_side_enemy
    && {alive (leader _x)}
    && {((leader _x) distance2D _position) < QUESTION_ENEMY_RANGE}
}) apply {[(leader _x) distance2D _position, getPos (leader _x)]};

if (_enemies isEqualTo [] || {(random 100) >= _chance}) exitWith {
    "STR_CIV_ANSWER_NOTHING" call _answer;
};

_enemies sort true;

GVAR(questionedTowns) set [_area, CBA_missionTime + QUESTION_COOLDOWN];
[((_enemies select 0) select 1) getPos [random TIP_MARKER_OFFSET, random 360]] call KPLIB_fnc_civilian_markTip;
"STR_CIV_ANSWER_TIP" call _answer;
