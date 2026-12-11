scriptName "fob_markers";

waitUntil {!isNil "KPLIB_saveLoaded"};
waitUntil {KPLIB_saveLoaded};

uiSleep 3;

private _markers = [];
private _markers_mobilespawns = [];

while {true} do {
    if (count _markers != count ([] call KPLIB_fnc_fob_getFobs)) then {
        {deleteMarkerLocal _x;} forEach _markers;
        _markers = [];

        for "_idx" from 0 to ((count ([] call KPLIB_fnc_fob_getFobs)) - 1) do {
            private _marker = createMarkerLocal [format ["fobmarker%1", _idx], markers_reset];
            _marker setMarkerTypeLocal "b_hq";
            _marker setMarkerSizeLocal [1.5, 1.5];
            _marker setMarkerPosLocal (([] call KPLIB_fnc_fob_getFobs) select _idx);
            _marker setMarkerTextLocal format ["FOB %1",KPLIB_militaryAlphabet select _idx];
            _marker setMarkerColorLocal "ColorYellow";
            _markers pushback _marker;
        };
    };

    if (KPLIB_param_mobileRespawn) then {
        private _respawn_trucks = [] call KPLIB_fnc_getMobileRespawns;

        if (count _markers_mobilespawns != count _respawn_trucks) then {
            {deleteMarkerLocal _x;} forEach _markers_mobilespawns;
            _markers_mobilespawns = [];

            for "_idx" from 0 to ((count _respawn_trucks) - 1) do {
                _marker = createMarkerLocal [format ["mobilespawn%1", _idx], markers_reset];
                _marker setMarkerTypeLocal "mil_end";
                _marker setMarkerColorLocal "ColorYellow";
                _markers_mobilespawns pushback _marker;
            };
        };

        if (count _respawn_trucks == count _markers_mobilespawns) then {
            for "_idx" from 0 to ((count _markers_mobilespawns) - 1) do {
                (_markers_mobilespawns select _idx) setMarkerPosLocal getPos (_respawn_trucks select _idx);
                (_markers_mobilespawns select _idx) setMarkerTextLocal format ["%1 %2", localize "STR_RESPAWN_TRUCK", mapGridPosition (_respawn_trucks select _idx)];
            };
        };
    };

    sleep 5;
};
