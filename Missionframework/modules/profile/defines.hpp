/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        State accessors and constants for the profile module.
*/

#define SVAR(var, val) (KPLIB_profileLogic set [#var, val])
#define GVAR(var) (KPLIB_profileLogic get #var)

#define DESPAWN_MARGIN 300
#define SPAWN_GRACE 20
#define SIDES [east, west, independent, civilian]

#define COMBAT_INTERVAL 15
#define COMBAT_RANGE 400
#define COMBAT_LOSS_SHARE 0.25
#define COMBAT_HOSTILE_BELOW 0.6
