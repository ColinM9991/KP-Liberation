/*
    File: fn_enemy_fireMortar.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lets a mortar position shell players the enemy saw in its range a moment ago.

    Parameter(s):
        _profile - Profile of the mortar position [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _sector = _data getOrDefault ["sector", ""];

if (
    (_data getOrDefault ["crew", 0]) < 1
    || {CBA_missionTime - (GVAR(mortarTimes) getOrDefault [_sector, NEVER]) < MORTAR_COOLDOWN}
) exitWith {};

private _position = [_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get;
private _targets = (values GVAR(sightings)) select {
    private _distance = (_x select 1) distance2D _position;

    CBA_missionTime - (_x select 0) < MORTAR_SIGHTING_AGE && {_distance > MORTAR_MIN_RANGE} && {_distance < MORTAR_RANGE}
};

if (_targets isEqualTo []) exitWith {};

private _target = (selectRandom _targets) select 1;

GVAR(mortarTimes) set [_sector, CBA_missionTime];

for "_round" from 1 to MORTAR_ROUNDS do {
    [{
        params ["_target"];

        private _shell = createVehicle [
            MORTAR_SHELL,
            (_target getPos [random MORTAR_SCATTER, random 360]) vectorAdd [0, 0, MORTAR_DROP_HEIGHT],
            [],
            0,
            "CAN_COLLIDE"
        ];

        _shell setVelocity [0, 0, MORTAR_DROP_SPEED];
    }, [_target], _round * MORTAR_ROUND_INTERVAL] call CBA_fnc_waitAndExecute;
};
