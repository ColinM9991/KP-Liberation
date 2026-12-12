/*
    File: CfgFunctions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Functions of the hud module.
*/

class Hud {
    file = "modules\hud\fnc";

    class hud_preInit {
        preInit = 1;
    };
    class hud_start {};
    class hud_update {};
    class hud_updateAttack {};
    class hud_updateResources {};
    class hud_updateActiveSectors {};
    class hud_updateSector {};
};
