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
