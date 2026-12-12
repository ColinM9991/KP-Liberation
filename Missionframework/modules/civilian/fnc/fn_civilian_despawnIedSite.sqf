/*
    File: fn_civilian_despawnIedSite.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Takes the objects of an IED site out of the world. A site that already went off is spent.

    Parameter(s):
        _site - Site [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

params [
    ["_site", locationNull, [locationNull]]
];

{
    if (alive _x || {_x isKindOf "Man"}) then {
        deleteVehicle _x;
    };
} forEach ((_site getVariable ["objects", []]) select {!isNull _x});

if (_site getVariable ["isTriggered", false]) then {
    _site setVariable ["isSpent", true];
};

_site setVariable ["objects", []];
_site setVariable ["mines", []];
_site setVariable ["charges", []];
