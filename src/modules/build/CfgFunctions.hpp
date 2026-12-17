/*
    File: CfgFunctions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Registers the build menu and server construction functions.
*/

class Build {
    file = "modules\build\fnc";

    class build_begin               {};
    class build_beginCore           {};
    class build_beginSingle         {};
    class build_end                 {};
    class build_buildItem           {};
    class build_confirmBuild        {};
    class build_canConstruct        {};
    class build_confirmBuildServer  {};
    class build_confirmSingle       {};
    class build_prepareCart         {};
    class build_checkCartItem       {};
    class build_recruitSquad        {};
    class build_addCartItem         {};
    class build_cameraRangeLimiter  {};
    class build_createCamera        {};
    class build_createBorder        {};
    class build_drawBoundingBox     {};
    class build_onDisplayLoad       {};
    class build_getItemDetails      {};
    class build_getBoundingBoxColor {};
    class build_getSurfaceVector    {};
    class build_isPositionInArea    {};
    class build_handleKeys          {};
    class build_handleMouse         {};
    class build_createObject        {};
    class build_getCursorObject     {};
    class build_canAffordBuildItem  {};
    class build_canBuildItem        {};
    class build_getBlockReason      {};
    class build_getCartTotals       {};
    class build_isSectorLocked      {};
    class build_refreshBuildList    {};
    class build_refreshHeader       {};
    class build_refreshControls     {};
    class build_isVehicleAllowed    {};
    class build_togglePanel         {};
    class build_beginFob            {};
    class build_requestFob          {};
    class build_requestSectorBuild  {};
    class build_isEditable          {};
    class build_editObject          {};
    class build_revertEdit          {};
    class build_refreshEditList     {};
    class build_confirmEditsServer  {};
    class build_preInit {
        preInit = 1;
    };
    class build_addFobDeployAction  {};
    class build_isBuilding          {};
};
