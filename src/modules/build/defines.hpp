/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-01-20
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        State accessors, cart defaults and controls for the build module.
*/

#ifndef DIK_ESCAPE
#include "\a3\ui_f\hpp\definedikcodes.inc"
#endif
#include "..\core\ui\style.hpp"

#define SVAR(var, val) (KPLIB_buildLogic setVariable [#var, val])
#define GVAR(var) (KPLIB_buildLogic getVariable #var)

#define BUILD_PERMISSION_CONSTRUCTION "construction"
#define BUILD_EMPTY_CART_TOTALS [0, 0, 0, 0, 0, 0, 0]
#define BUILD_KEY_CONFIRM DIK_RETURN
#define BUILD_KEY_CONFIRM_ALT DIK_NUMPADENTER
#define BUILD_KEY_NVG DIK_N
#define BUILD_KEY_REMOVE DIK_C
#define BUILD_KEY_VECTOR DIK_V
#define BUILD_KEY_CANCEL DIK_ESCAPE
#define BUILD_FOB_ACTION_RADIUS 10
#define BUILD_FOB_ACTION_PRIORITY -752
#define BUILD_EDIT_UNHIDE_TIMEOUT 5
