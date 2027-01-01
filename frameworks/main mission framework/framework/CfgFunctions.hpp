class SOCOM {
    class Zeus {
        file = "framework\zeus";
        class registerZeusMenu {};
        class openZeusPanel {};
        class requestZeusAction {};
        class deliverMessage {};
    };
    class Logistics {
        file = "framework\logistics";
        class loadSupplyProfile {};
        class addSupplyCrate {};
        class spawnSupplyCrate {};
        class addVehicleSupplies { file = "framework\logistics\fn_addSupplyCrate.sqf"; };
    };
    class Intel {
        file = "framework\intel";
        class initIntel {};
        class addIntel {};
        class collectIntel {};
    };
    class Briefing {
        file = "framework\briefing";
        class addBriefing {};
        class briefingSlides {};
        class initBriefing { preInit = 1; };
        class selectBriefingSlide {};
    };
    class Core {
        file = "framework\core";
        class configure { preInit = 1; };
        class validProfileId {};
    };
};
