// Auf allen Maschinen vor Eden-Objekt-Inits. Keine Netzwerkoperationen.
call compile preprocessFileLineNumbers "config\framework.sqf";
[] call SOCOM_fnc_initIntel;
