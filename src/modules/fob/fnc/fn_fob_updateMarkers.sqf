/*
    File: fn_fob_updateMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Recreates the local map markers of the FOBs.

    Parameter(s):
        _fobs - Positions of the FOBs [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_fobs", [], [[]]]
];

if (_fobs isEqualTo GVAR(markedFobs)) exitWith {};

{
    deleteMarkerLocal _x;
} forEach GVAR(fobMarkers);

private _markers = [];
{
    private _marker = createMarkerLocal [format ["%1%2", FOB_MARKER_PREFIX, _forEachIndex], _x];
    _marker setMarkerTypeLocal "b_hq";
    _marker setMarkerSizeLocal [1.5, 1.5];
    _marker setMarkerTextLocal format ["FOB %1", KPLIB_militaryAlphabet select _forEachIndex];
    _marker setMarkerColorLocal "ColorYellow";
    _markers pushBack _marker;
} forEach _fobs;

private _markedFobs = +_fobs;

SVAR(fobMarkers, _markers);
SVAR(markedFobs, _markedFobs);
