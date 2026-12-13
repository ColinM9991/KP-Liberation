/*
    File: CfgFunctions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Functions of the command module.
*/

class Command {
    file = "modules\command\fnc";

    class command_preInit {
        preInit = 1;
    };
    class command_load {};
    class command_save {};
    class command_start {};
    class command_getCommander {};
    class command_getPermissions {};
    class command_registerPermission {};
    class command_getPermissionTypes {};
    class command_resolveFlags {};
    class command_getDefaultFlags {};
    class command_convertLegacyPermissions {};
    class command_hasDirectAccess {};
    class command_hasPermission {};
    class command_updateOwnPermissions {};
    class command_setPermissions {};
    class command_addPlayer {};
    class command_addConnectedPlayers {};
    class command_initPlayer {};
    class command_enforceWhitelist {};
    class command_checkVehiclePermission {};
    class command_openPermissions {};
    class command_fillPermissions {};
    class command_createPermissionRow {};
    class command_togglePermission {};
    class command_refreshPermissionRow {};
    class command_savePermissions {};
    class command_getPermissionColumnWidth {};
    class command_createPermissionHeader {};
    class command_resetPermissions {};
    class command_exportPermissions {};
    class command_importPermissions {};
    class command_playerHasPermission {};
    class command_getGarrisonSector {};
    class command_updateGarrisonSector {};
    class command_addGarrisonAction {};
    class command_getGarrisonCandidates {};
    class command_openGarrison {};
    class command_refreshGarrison {};
    class command_requestGarrisonAssign {};
    class command_canManageGarrison {};
    class command_assignGarrison {};
    class command_releaseGarrison {};
    class command_requestZeus {};
    class command_createZeus {};
    class command_updateZeusArea {};
    class command_updateZeusAreas {};
    class command_initAssignedZeus {};
    class command_handlePlacedZeusObject {};
    class command_syncZeusObjects {};
    class command_requestHighCommandUpdate {};
    class command_isZeusEditable {};
    class command_addZeusObjects {};
    class command_startHighCommand {};
    class command_updateHighCommand {};
    class command_linkSupportModule {};
    class command_createSupportModules {};
};
