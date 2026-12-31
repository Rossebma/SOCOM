// [Text] -> nichts. Ausschließlich Servermeldungen für den lokalen Spieler anzeigen.
if (!hasInterface || {!isRemoteExecuted} || {remoteExecutedOwner != 2}) exitWith {};
params [["_message", "", [""]]];
systemChat _message;
