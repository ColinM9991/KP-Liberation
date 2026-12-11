/*
    File: fn_core_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Declares core module state. Runs on every machine before mission objects are initialized.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

KPLIB_coreLogic = createHashMap;

SVAR(objectInitsCache, createHashMap);

["Module initialized", "CORE"] call KPLIB_fnc_core_log;
