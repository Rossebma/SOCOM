// Bei vorhandener Freigabeliste in CfgRemoteExec >> Functions einbinden.
class SOCOM_fnc_requestZeusAction { allowedTargets = 2; jip = 0; };
class SOCOM_fnc_deliverMessage { allowedTargets = 0; jip = 0; };
class SOCOM_fnc_collectIntel { allowedTargets = 2; jip = 0; };
class SOCOM_fnc_selectBriefingSlide { allowedTargets = 2; jip = 0; };
#ifdef SOCOM_WITH_MEDIC
    #include "medic-script\CfgRemoteExec.hpp"
#endif
