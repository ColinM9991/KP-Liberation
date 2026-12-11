/*
    File: CfgFunctions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Functions of the enemy module.
*/

class Enemy {
    file = "modules\enemy\fnc";

    class enemy_preInit {
        preInit = 1;
    };
    class enemy_requestGarrison {};
    class enemy_getGarrisonComposition {};
    class enemy_spawnGarrison {};
    class enemy_removeGarrison {};
    class enemy_deleteGarrison {};
    class enemy_reactToCapture {};
    class enemy_surrenderUnits {};
    class enemy_counterAttack {};
};
