/*
    File: style.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Icons and colours shared by the dialogs and the scripts that fill them.
*/

#ifndef UI_STYLE_INCLUDED
#define UI_STYLE_INCLUDED

#define UI_FONT_LIST "RobotoCondensedLight"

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
#define UI_ICON_TRUCK "\a3\ui_f\data\igui\cfg\simpletasks\types\truck_ca.paa"
#define UI_ICON_USER "\a3\ui_f\data\igui\cfg\simpletasks\types\meet_ca.paa"
#define UI_ICON_BASE "\a3\ui_f\data\igui\cfg\simpletasks\types\defend_ca.paa"
#define UI_ICON_MAP "\a3\ui_f\data\igui\cfg\simpletasks\types\map_ca.paa"
#define UI_ICON_TARGET "\a3\ui_f\data\igui\cfg\simpletasks\types\target_ca.paa"
#define UI_ICON_ATTACK "\a3\ui_f\data\igui\cfg\simpletasks\types\attack_ca.paa"
#define UI_ICON_DOWNLOAD "\a3\ui_f\data\igui\cfg\simpletasks\types\download_ca.paa"
#define UI_ICON_HEAL "\a3\ui_f\data\igui\cfg\simpletasks\types\heal_ca.paa"
#define UI_ICON_DONE "\a3\ui_f\data\igui\cfg\simpletasks\types\documents_ca.paa"
#define UI_ICON_CHECK "\a3\ui_f\data\map\diary\icons\taskSucceeded_ca.paa"
#define UI_ICON_RANK "\a3\ui_f\data\gui\cfg\ranks\%1_gs.paa"
#define UI_ICON_KILLED "\a3\ui_f\data\igui\cfg\simpletasks\types\kill_ca.paa"
#define UI_ICON_TIME "\a3\ui_f\data\igui\cfg\simpletasks\types\wait_ca.paa"
#define UI_ICON_PARACHUTE "\a3\ui_f\data\igui\cfg\simpletasks\types\land_ca.paa"

#define UI_RGBA_WHITE [1, 1, 1, 1]
#define UI_RGBA_MUTED [1, 1, 1, 0.6]
#define UI_RGBA_FAINT [1, 1, 1, 0.35]
#define UI_RGBA_SUPPLIES [0.45, 0.8, 0.35, 1]
#define UI_RGBA_AMMO [0.92, 0.36, 0.3, 1]
#define UI_RGBA_FUEL [0.95, 0.78, 0.25, 1]
#define UI_RGBA_INTEL [0.3, 0.62, 1, 1]
#define UI_RGBA_BLUFOR [0, 0.3, 0.6, 1]
#define UI_RGBA_OPFOR [0.5, 0, 0, 1]
#define UI_RGBA_ACTIVE [profileNamespace getVariable ["GUI_BCG_RGB_R", 0.13], profileNamespace getVariable ["GUI_BCG_RGB_G", 0.54], profileNamespace getVariable ["GUI_BCG_RGB_B", 0.21], 0.8]
#define UI_RGBA_BUTTON [0, 0, 0, 0.8]

#endif
