if (isNil "SOCOM_briefingSlides") then {
    SOCOM_briefingSlides = [];
    for "_number" from 1 to 99 do {
        private _suffix = if (_number < 10) then {format ["0%1", _number]} else {str _number};
        private _stem = "images\briefing\briefing_" + _suffix;
        private _path = _stem + ".paa";
        if (!fileExists _path) then {_path = _stem + ".jpg"};
        if (fileExists _path) then {
            SOCOM_briefingSlides pushBack [_number, _path];
        };
    };
};

SOCOM_briefingSlides
