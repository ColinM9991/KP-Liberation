/*
    File: fn_campaign_end.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Ends the campaign: flags the end game, sends the campaign statistics to every machine and writes them to the log.
        All AI units are deleted shortly after.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

KPLIB_endgame = 1;
publicVariable "KPLIB_endgame";

private _rabbits = round (random 75) + round (random 80);
private _stats = KPLIB_statNames apply {missionNamespace getVariable [_x, 0]};
_stats pushBack _rabbits;

["KPLIB_campaign_event_ended", [_stats]] call CBA_fnc_globalEvent;

["------------------------------------", "MISSION END"] call KPLIB_fnc_core_log;
[format ["Playtime: %1", [stats_playtime] call KPLIB_fnc_core_secondsToTimer], "MISSION END"] call KPLIB_fnc_core_log;
{
    [format ["%1: %2", _x, _stats select _forEachIndex], "MISSION END"] call KPLIB_fnc_core_log;
} forEach KPLIB_statNames;
[format ["Rabbits killed: %1", _rabbits], "MISSION END"] call KPLIB_fnc_core_log;
["------------------------------------", "MISSION END"] call KPLIB_fnc_core_log;

[{
    {
        deleteVehicle _x;
    } forEach (allUnits select {!isPlayer _x});
}, [], VICTORY_CLEANUP_DELAY] call CBA_fnc_waitAndExecute;
