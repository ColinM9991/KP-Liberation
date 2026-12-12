/*
    File: fn_enemy_unloadTroops.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Puts a squad into a troop transport that reached its unload point, lets it dismount and then
        sends the transport and the squad against the player objective.

    Parameter(s):
        _vehicle - Troop transport [OBJECT, defaults to objNull]
        _objective - Position of the player objective [ARRAY, defaults to []]
        _origin - Position the squad is created at before it boards [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_vehicle", objNull, [objNull]],
    ["_objective", [], [[]]],
    ["_origin", [0, 0, 0], [[]]]
];

if (!alive _vehicle || {!alive (driver _vehicle)}) exitWith {};

private _crew = group (driver _vehicle);
private _crewCount = count (crew _vehicle);
private _squad = createGroup [KPLIB_side_enemy, true];

[_squad, ([] call KPLIB_fnc_enemy_getSquadComposition) apply {[_x, _origin, "PRIVATE", 0.5]}, {
    params ["_unit", "_arguments"];
    _arguments params ["_vehicle"];

    _unit moveInCargo _vehicle;
}, {
    params ["_squad", "_arguments"];
    _arguments params ["_vehicle", "_objective", "_crew", "_crewCount"];

    {
        deleteWaypoint _x;
    } forEachReversed (waypoints _squad);

    [{
        params ["_vehicle", "_objective", "_crew", "_crewCount", "_squad"];

        private _position = getPosATL _vehicle;
        private _unload = _crew addWaypoint [_position, 0, 0];
        _unload setWaypointType "TR UNLOAD";
        _unload setWaypointCompletionRadius 200;

        private _getOut = _squad addWaypoint [_position, 0];
        _getOut setWaypointType "GETOUT";
        _getOut setWaypointCompletionRadius 200;
        _getOut synchronizeWaypoint [_unload];

        {
            unassignVehicle _x;
        } forEach (units _squad);
        _squad leaveVehicle _vehicle;
        (units _squad) allowGetIn false;

        [_squad, _position, 250, ["MOVE"], ["UNCHANGED", "UNCHANGED", "NO CHANGE", 5]] call KPLIB_fnc_core_addWaypoints;

        [{
            params ["_vehicle", "", "", "_crewCount"];

            !alive _vehicle || {count (crew _vehicle) <= _crewCount}
        }, {
            [{
                params ["", "_objective", "_crew", "", "_squad"];

                {
                    deleteWaypoint _x;
                } forEachReversed (waypoints _crew);

                [_crew, _objective, 100, ["SAD"], ["NORMAL", "COMBAT", "RED", 30]] call KPLIB_fnc_core_addWaypoints;
                [_crew, _objective, 100, ["SAD", "CYCLE"]] call KPLIB_fnc_core_addWaypoints;

                [{
                    [_this] call KPLIB_fnc_enemy_directBattlegroup;
                    [_this] call KPLIB_fnc_core_offloadGroup;
                }, _squad, TRANSPORT_ATTACK_DELAY] call CBA_fnc_waitAndExecute;
            }, _this, TRANSPORT_LEAVE_DELAY] call CBA_fnc_waitAndExecute;
        }, _this] call CBA_fnc_waitUntilAndExecute;
    }, [_vehicle, _objective, _crew, _crewCount, _squad], TRANSPORT_BOARDING_DELAY] call CBA_fnc_waitAndExecute;
}, [_vehicle, _objective, _crew, _crewCount]] call KPLIB_fnc_core_spawnUnits;
