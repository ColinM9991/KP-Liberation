/*
    File: fn_enemy_weakenProfile.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Takes the losses of a fight between virtual groups out of an enemy profile.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]
        _losses - Strength that is lost [NUMBER, defaults to 0]

    Returns:
        Somebody is left of the group [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]],
    ["_losses", 0, [0]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _units = _data getOrDefault ["units", []];
private _squads = _data getOrDefault ["squads", []];
private _vehicles = _data getOrDefault ["vehicles", []];

for "_loss" from 1 to (floor _losses + ([0, 1] select ((random 1) < _losses % 1))) do {
    switch (true) do {
        case (_units isNotEqualTo []): {
            _units deleteAt 0;
        };
        case (_squads isNotEqualTo []): {
            private _squad = _squads select 0;

            _squad deleteAt 0;

            if (_squad isEqualTo []) then {
                _squads deleteAt 0;
            };
        };
        case (_vehicles isNotEqualTo [] && {(random VEHICLE_STRENGTH) < 1}): {
            _vehicles deleteAt 0;
        };
        case ("vehicle" in _data && {(random VEHICLE_STRENGTH) < 1}): {
            _data deleteAt "vehicle";
        };
    };
};

([_profile] call KPLIB_fnc_enemy_getProfileStrength) > 0
