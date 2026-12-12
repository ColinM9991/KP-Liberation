/*
    File: fn_civilian_updateIedSite.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Runs a placed IED site: the triggerman fires when players are in the kill zone, the bomber walks at them, and the site ends when it is cleared or blown.

    Parameter(s):
        _site - Site [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_site", locationNull, [locationNull]]
];

if (_site getVariable ["isSpent", true] || {_site getVariable ["isFiring", false]}) exitWith {};

private _position = _site getVariable "position";
private _players = (allPlayers - (entities "HeadlessClient_F")) select {alive _x};
private _bomber = _site getVariable ["bomber", objNull];

if ((_site getVariable "variant") isEqualTo "bomber") exitWith {
    if (!alive _bomber || {captive _bomber}) exitWith {
        [_site] call KPLIB_fnc_civilian_clearIedSite;
    };

    private _near = _players inAreaArray [getPosATL _bomber, IED_BOMBER_SIGHT, IED_BOMBER_SIGHT];

    if (_near isEqualTo []) exitWith {};

    private _target = _near select 0;

    if ((_bomber distance _target) < IED_BOMBER_RANGE) exitWith {
        [_site, _bomber] call KPLIB_fnc_civilian_detonateIed;
        _site setVariable ["isSpent", true];
    };

    _bomber doMove (getPosATL _target);
};

{
    if (!mineActive _x) then {
        private _mine = _x;

        (_site getVariable "mines") deleteAt ((_site getVariable "mines") find _mine);

        if (((_mine nearEntities [["Man", "Car", "Tank"], IED_BLAST_CHECK_RADIUS]) findIf {damage _x > 0.1 || {!alive _x}}) > -1) then {
            [_site, _position] call KPLIB_fnc_civilian_handleIedBlast;
        };
    };
} forEach +(_site getVariable ["mines", []]);

private _charges = _site getVariable ["charges", []];
private _triggerman = _site getVariable ["triggerman", objNull];

if (_charges isNotEqualTo [] && {!alive _triggerman || {captive _triggerman}}) exitWith {
    [_site] call KPLIB_fnc_civilian_clearIedSite;
};

if (_charges isEqualTo []) exitWith {
    if ((_site getVariable ["mines", []]) isEqualTo []) then {
        _site setVariable ["isSpent", true];
    };
};

private _armed = _charges select {_x getVariable ["KPLIB_civilian_iedProp", false]};
private _eye = eyePos _triggerman;
private _inZone = _armed select {
    private _radius = [IED_KILL_RADIUS, IED_VBIED_RADIUS] select (_x isKindOf "Car");

    (_players inAreaArray [getPosATL _x, _radius, _radius]) isNotEqualTo []
    && {(lineIntersectsSurfaces [_eye, (getPosASL _x) vectorAdd [0, 0, 1], _triggerman, _x, true, 1]) isEqualTo []}
};

if (_inZone isEqualTo []) exitWith {};

_site setVariable ["isFiring", true];

[{
    params ["_site", "_charges"];

    _site setVariable ["isFiring", false];

    {
        [_site, _x] call KPLIB_fnc_civilian_detonateIed;
    } forEach (_charges select {alive _x && {_x getVariable ["KPLIB_civilian_iedProp", false]}});
}, [_site, _armed], IED_DETONATION_DELAY] call CBA_fnc_waitAndExecute;
