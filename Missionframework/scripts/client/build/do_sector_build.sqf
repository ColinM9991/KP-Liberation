if (((_this select 3) select 0) != KPLIB_b_smallStorage) exitWith {
    ["KPLIB_resources_event_facilityRequested", [(player getVariable ["KPLIB_nearProd", []]) param [1, ""], (_this select 3) select 0, player]] call CBA_fnc_serverEvent;
};

private _sectorPos = markerPos ([100] call KPLIB_fnc_getNearestSector);

["KPLIB_build_event_sectorStorageRequested", _sectorPos] call CBA_fnc_localEvent;