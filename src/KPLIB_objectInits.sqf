/*
    Specific object init codes depending on classnames.

    Format:
    [
        Array of classnames as strings <ARRAY>,
        Code to apply <CODE>,
        Allow inheritance <BOOL> (default false)
    ]
    _this is the reference to the object with the classname
    The code runs on every machine when an object of the class initializes, including for players who join later,
    so wrap commands with a global effect in a local or isServer check

    Example:
        KPLIB_objectInits = [
            [
                ["O_soldierU_F"],
                {systemChat "CSAT urban soldier was spawned!"}
            ],
            [
                ["CAManBase"],
                {systemChat format ["Some human named '%1' was spawned!", name _this]},
                true
            ]
        ];
*/

KPLIB_objectInits = [
    // Set KP logo on white flag
    [
        ["Flag_White_F"],
        {if (local _this) then {_this setFlagTexture "res\flag_kp_co.paa";};}
    ],

    // Add helipads to zeus, as they can't be recycled after built
    [
        ["Helipad_base_F", "LAND_uns_Heli_pad", "Helipad", "LAND_uns_evac_pad", "LAND_uns_Heli_H"],
        {if (isServer) then {{_x addCuratorEditableObjects [[_this], true]} forEach allCurators;};},
        true
    ],

    // Add ViV and build action to FOB box/truck
    [
        [KPLIB_b_fobBox, KPLIB_b_fobTruck],
        {
            private _isBox = (typeOf _this) isEqualTo KPLIB_b_fobBox;

            if (_isBox && {local _this}) then {
                [_this] call KPLIB_fnc_fob_setBoxMass;
            };

            if (hasInterface) then {
                if (_isBox) then {
                    [_this] call KPLIB_fnc_logistics_addViVActions;
                };

                [_this] call KPLIB_fnc_build_addFobDeployAction;
            };
        }
    ],

    // Add FOB building damage override and repack action
    [
        [KPLIB_b_fobBuilding],
        {
            if (local _this) then {
                _this allowDamage false;
            };

            if (hasInterface) then {
                [_this] call KPLIB_fnc_fob_addRepackageAction;
            };
        }
    ],

    // Add ViV action to Arsenal crate
    [
        [KPLIB_b_arsenal],
        {if (hasInterface) then {[_this] call KPLIB_fnc_logistics_addViVActions;};}
    ],

    // Add ACE variables to corresponding building types
    [
        [KPLIB_b_logiStation],
        {_this setVariable ["ace_isRepairFacility", 1];}
    ],
    [
        KPLIB_medical_facilities,
        {_this setVariable ["ace_medical_isMedicalFacility", true];}
    ],
    [
        KPLIB_medical_vehicles,
        {_this setVariable ["ace_medical_isMedicalVehicle", true];}
    ],

    // Switch on AA radars
    [
        ["B_Radar_System_01_F"],
        {if (local _this) then {_this setVehicleRadar 1;};}
    ],

    // Lock SAM allSites
    [
        ["B_Radar_System_01_F", "B_SAM_System_03_F"],
        {
            if (local _this) then {
                _this setVehicleLock "LOCKED";
                _this lockDriver true;
            };
        }
    ],

    // Hide Cover on big GM trucks
    [
        ["gm_ge_army_kat1_454_cargo", "gm_ge_army_kat1_454_cargo_win"],
        {if (local _this) then {_this animateSource ["cover_unhide", 0, true];};}
    ],

    // Add valid vehicles to support module, if system is enabled
    [
        KPLIB_param_supportModule_artyVeh,
        {if (isServer && {KPLIB_param_supportModule > 0}) then {KPLIB_param_supportModule_arty synchronizeObjectsAdd [_this];};}
    ]
];
