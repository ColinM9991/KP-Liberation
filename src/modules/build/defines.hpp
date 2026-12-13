/*
    File: defines.hpp
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2026-01-20
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT
    
    Description:
        No description added yet.
*/
#ifndef DIK_ESCAPE
#include "\a3\ui_f\hpp\definedikcodes.inc"
#endif
#include "..\core\ui\style.hpp"

#define SVAR(var, val) (KPLIB_buildLogic setVariable [#var, val])
#define GVAR(var) (KPLIB_buildLogic getVariable #var)

#define BUILD_KEY_CONFIRM DIK_RETURN
#define BUILD_KEY_CONFIRM_ALT DIK_NUMPADENTER
#define BUILD_KEY_NVG DIK_N
#define BUILD_KEY_REMOVE DIK_C
#define BUILD_KEY_VECTOR DIK_V
#define BUILD_KEY_CANCEL DIK_ESCAPE
#define BUILD_FOB_MIN_FOB_DISTANCE 1000
#define BUILD_EDIT_UNHIDE_TIMEOUT 5
