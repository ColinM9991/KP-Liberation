/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        State accessors and constants for the persistence module.
*/

#define SVAR(var, val) (KPLIB_persistenceLogic set [#var, val])
#define GVAR(var) (KPLIB_persistenceLogic get #var)

#define SAVE_FORMAT_VERSION 2
