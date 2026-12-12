/*
    File: CfgFunctions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Functions of the persistence module.
*/

class Persistence {
    file = "modules\persistence\fnc";

    class persistence_preInit {
        preInit = 1;
    };
    class persistence_init {};
    class persistence_load {};
    class persistence_save {};
    class persistence_write {};
    class persistence_requestSave {};
    class persistence_wipe {};
    class persistence_addAdminAction {};
    class persistence_openAdmin {};
    class persistence_refreshAdmin {};
    class persistence_export {};
    class persistence_storeExport {};
    class persistence_requestImport {};
    class persistence_import {};
    class persistence_migrateLegacySave {};
};
