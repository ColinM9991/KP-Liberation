/*
    File: fn_player_applyViewDistance.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets the view distance and the object view distance for what the player is in: on foot, a ground
        vehicle or boat, or an aircraft. The distance is scaled by the frame rate factor.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _options = GVAR(options);
private _vehicle = objectParent player;
private _name = switch (true) do {
    case (isNull _vehicle): {"viewFoot"};
    case (_vehicle isKindOf "Air"): {"viewAir"};
    default {"viewVehicle"};
};
private _distance = ((_options get _name) * GVAR(viewFactor)) max OPTIONS_VIEW_MIN;

setViewDistance _distance;
setObjectViewDistance ((_distance * (_options get "objectView") / 100) max OPTIONS_VIEW_MIN);
