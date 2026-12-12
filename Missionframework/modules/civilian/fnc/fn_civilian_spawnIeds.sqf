/*
    File: fn_civilian_spawnIeds.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Places IEDs next to roads around a sector and hands them to the IED state machine of this
        machine, which is started on first use.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]
        _radius - Radius around the sector to place them in [NUMBER, defaults to 100]
        _count - Number of IEDs [NUMBER, defaults to 0]
        _ambush - IEDs belong to an ambush in a player sector [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]],
    ["_radius", 100, [0]],
    ["_count", 0, [0]],
    ["_ambush", false, [false]]
];

for "_index" from 1 to (round _count) do {
    private _road = [(markerPos _sector) getPos [random _radius, random 360], _radius, []] call BIS_fnc_nearestRoad;

    if (isNull _road) then {continue};

    private _mine = createMine [selectRandom IED_CLASSES, (getPosATL _road) getPos [IED_ROAD_OFFSET, random 360], [], 0];
    _mine setDir (random 360);

    private _ied = [] call CBA_fnc_createNamespace;

    _ied setVariable ["mine", _mine];
    _ied setVariable ["sector", _sector];
    _ied setVariable ["ambush", _ambush];
    _ied setVariable ["createdAt", CBA_missionTime];
    _ied setVariable ["infantry", 1 + ceil (random 2)];
    _ied setVariable ["strong", !_ambush && {(random 100) < IED_STRONG_CHANCE}];

    GVAR(ieds) pushBack _ied;
};

if (isNil {GVAR(iedMachine)}) then {
    SVAR(iedMachine, [] call KPLIB_fnc_civilian_createIedMachine);
};
