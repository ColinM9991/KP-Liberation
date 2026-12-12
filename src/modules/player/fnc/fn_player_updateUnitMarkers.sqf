/*
    File: fn_player_updateUnitMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Moves the unit map markers to their units and vehicles.
        Every few runs the set of markers is brought in line with who is on foot and who is in a vehicle.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _ticks = GVAR(unitMarkerTicks);

SVAR(unitMarkerTicks, (_ticks + 1) % UNIT_MARKER_REFRESH_TICKS);

if (_ticks == 0) then {
    [] call KPLIB_fnc_player_refreshUnitMarkers;
};

{
    _x params ["_object", "_marker"];

    private _isDown = _object isKindOf "CAManBase" && {lifeState _object == INCAPACITATED};

    _marker setMarkerPosLocal (getPosASL _object);
    _marker setMarkerDirLocal ([getDir _object, 0] select _isDown);
} forEach GVAR(unitMarkers);
