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
    class Arsenal {
        file = "framework\arsenal";
        class addArsenal {};
    };
    class Core {
        file = "framework\core";
        class configure { preInit = 1; };
        class validProfileId {};
    };
};
