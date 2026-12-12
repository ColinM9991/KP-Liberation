/*
    File: CfgFunctions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Functions of the profile module.
*/

class Profile {
    file = "modules\profile\fnc";

    class profile_preInit {
        preInit = 1;
    };
    class profile_start {};
    class profile_registerType {};
    class profile_create {};
    class profile_remove {};
    class profile_exists {};
    class profile_get {};
    class profile_setRoute {};
    class profile_createMachine {};
    class profile_move {};
    class profile_track {};
    class profile_isPlayerNear {};
    class profile_spawn {};
    class profile_despawn {};
    class profile_destroy {};
    class profile_isSpawning {};
    class profile_isDestroyed {};
    class profile_isNeeded {};
    class profile_getProfiles {};
    class profile_save {};
    class profile_load {};
    class profile_fight {};
    class profile_resolveFight {};
};
