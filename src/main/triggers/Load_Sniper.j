trigger gg_trg_Load_Sniper = null

function Trig_Load_Sniper_Actions
    AbilityPreload('A0QR', 6)
    AbilityPreload('A0QV', 6)
    AbilityPreload('A0QT', 6)
    AbilityPreload('A0QU', 3)
    AbilityPreload('A0QS', 6)
    AbilityPreload('B05A', 1)
    EffectPreload("Abilities\\Weapons\\SteamTank\\SteamTankImpact.mdl")
    EffectPreload("Abilities\\Weapons\\GyroCopter\\GyroCopterMissile.mdl")
    EffectPreload("Abilities\\Weapons\\GyroCopter\\GyroCopterImpact.mdl")
    EffectPreload("Abilities\\Weapons\\CannonTowerMissile\\CannonTowerMissile.mdl")
    EffectPreload("Abilities\\Weapons\\Rifle\\RifleImpact.mdl")
    EffectPreload("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodPeasant.mdl")
    EffectPreload("Effects\\Fire Uber.mdx")
    EffectPreload("Effects\\CircleOutBuff.mdx")
    EffectPreload("Abilities\\Weapons\\Mortar\\MortarMissile.mdl")
    EnableTrigger(gg_trg_Case_Shot)
    EnableTrigger(gg_trg_Learn_Fire_Position)
    EnableTrigger(gg_trg_Dwarf_Cannon)
endfunction

function InitTrig_Load_Sniper
    gg_trg_Load_Sniper = CreateTrigger()
    TriggerAddAction(gg_trg_Load_Sniper, function Trig_Load_Sniper_Actions)
endfunction
