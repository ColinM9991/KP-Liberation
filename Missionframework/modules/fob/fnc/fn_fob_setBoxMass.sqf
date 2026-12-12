/*
    File: fn_fob_setBoxMass.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets the mass of a FOB box just below what Potato 01 can sling load, between 1000 and 3000.

    Parameter(s):
        _box - FOB box [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_box", objNull, [objNull]]
];

private _liftable = getNumber (configFile >> "CfgVehicles" >> KPLIB_b_potato01 >> "slingLoadMaxCargoMass") - BOX_MASS_MARGIN;
private _mass = BOX_MASS_MIN max (_liftable min BOX_MASS_MAX);

if (local _box) then {
    _box setMass _mass;
} else {
    [_box, _mass] remoteExec ["setMass", _box];
};
