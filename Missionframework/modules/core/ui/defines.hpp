/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shared grid sizes, colours and icons for every mission dialog and the HUD.
*/

#include "\a3\3DEN\UI\macros.inc"
#include "\a3\3DEN\UI\macroexecs.inc"
#include "\a3\ui_f\hpp\defineResincl.inc"

#define UI_W(N) ((N) * GRID_W)
#define UI_H(N) ((N) * GRID_H)
#define UI_CENTER_X(N) (safeZoneX + (safeZoneW - UI_W(N)) / 2)
#define UI_CENTER_Y(N) (safeZoneY + (safeZoneH - UI_H(N)) / 2)
#define UI_RIGHT_X(N, GUTTER) (safeZoneX + safeZoneW - UI_W((N) + (GUTTER)))

#define UI_ROW 5
#define UI_TITLE 6
#define UI_GAP 1
#define UI_PAD 2
#define UI_BUTTON 26
#define UI_FOOTER (UI_ROW + 2 * UI_GAP)

#define UI_TEXT_S (3.6 * GRID_H)
#define UI_TEXT_M (4.32 * GRID_H)
#define UI_TEXT_L (5 * GRID_H)
#define UI_TEXT_XL (7 * GRID_H)
#define UI_TEXT_HUGE (12 * GRID_H)

#define UI_FONT_TITLE "PuristaMedium"
#define UI_FONT_NUMBER "PuristaSemibold"

#define UI_COLOR_PANEL {0.04, 0.05, 0.04, 0.86}
#define UI_COLOR_SECTION {1, 1, 1, 0.06}
#define UI_COLOR_STRIPE {1, 1, 1, 0.03}
#define UI_COLOR_MUTED {1, 1, 1, 0.6}
#define UI_COLOR_HUD_PANEL {0, 0, 0, 0.45}
#define UI_COLOR_ACTIVE {"(profileNamespace getVariable ['GUI_BCG_RGB_R', 0.13])", "(profileNamespace getVariable ['GUI_BCG_RGB_G', 0.54])", "(profileNamespace getVariable ['GUI_BCG_RGB_B', 0.21])", 0.8}
#define UI_COLOR_IGUI_TEXT {"(profileNamespace getVariable ['IGUI_TEXT_RGB_R', 1])", "(profileNamespace getVariable ['IGUI_TEXT_RGB_G', 1])", "(profileNamespace getVariable ['IGUI_TEXT_RGB_B', 1])", 1}
#define UI_COLOR_IGUI_ERROR {"(profileNamespace getVariable ['IGUI_ERROR_RGB_R', 0.8])", "(profileNamespace getVariable ['IGUI_ERROR_RGB_G', 0])", "(profileNamespace getVariable ['IGUI_ERROR_RGB_B', 0])", 1}
#define UI_COLOR_SUPPLIES {0.45, 0.8, 0.35, 1}
#define UI_COLOR_AMMO {0.92, 0.36, 0.3, 1}
#define UI_COLOR_FUEL {0.95, 0.78, 0.25, 1}
#define UI_COLOR_INTEL {0.3, 0.62, 1, 1}

#define UI_ICON_SUPPLIES "\a3\ui_f\data\igui\cfg\simpletasks\types\box_ca.paa"
#define UI_ICON_AMMO "\a3\ui_f\data\igui\cfg\simpletasks\types\rearm_ca.paa"
#define UI_ICON_FUEL "\a3\ui_f\data\igui\cfg\simpletasks\types\refuel_ca.paa"
#define UI_ICON_INTEL "\a3\ui_f\data\igui\cfg\simpletasks\types\intel_ca.paa"
#define UI_ICON_FOB "\a3\ui_f\data\map\markers\handdrawn\flag_CA.paa"
#define UI_ICON_UNITS "\a3\Ui_F_Curator\Data\Displays\RscDisplayCurator\modeGroups_ca.paa"
#define UI_ICON_HELI "\a3\air_f_beta\Heli_Transport_01\Data\UI\Map_Heli_Transport_01_base_CA.paa"
#define UI_ICON_PLANE "\a3\Air_F_EPC\Plane_CAS_01\Data\UI\Map_Plane_CAS_01_CA.paa"
#define UI_ICON_ALERT "\a3\ui_f\data\map\markers\handdrawn\warning_CA.paa"
#define UI_ICON_CIVILIANS "\a3\ui_f\data\map\mapcontrol\tourism_CA.paa"
