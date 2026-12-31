// [Profil-ID] -> BOOL. Begrenzung auf einfache Dateinamen.
params [["_id", "", [""]]];
private _allowed = toArray "abcdefghijklmnopqrstuvwxyz0123456789_-";
_id != "" && { (toArray toLower _id) findIf { !(_x in _allowed) } == -1 }
