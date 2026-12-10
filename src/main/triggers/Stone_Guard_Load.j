trigger gg_trg_Stone_Guard_Load = null

function Trig_Stone_Guard_Load_Actions
    AbilityPreload('A0MI', 6)
    AbilityPreload('A0ML', 6)
    AbilityPreload('A0MK', 6)
    AbilityPreload('A0MM', 3)
    AbilityPreload('A0MJ', 6)
    AbilityPreload('B04I', 1)
    AbilityPreload('B04J', 1)
    EffectPreload("Effects\\Stone Shield.mdx")
    EffectPreload("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodKnight.mdl")
    EffectPreload("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodMortarTeam.mdl")
    EffectPreload("Effects\\RockV4.mdl")
    EffectPreload("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl")
    EffectPreload("Effects\\StoneSmall.mdl")
    EffectPreload("Abilities\\Weapons\\CannonTowerMissile\\CannonTowerMissile.mdl")
    EffectPreload("Effects\\Stonespear.mdl")
    EffectPreload("Abilities\\Spells\\Other\\Volcano\\VolcanoDeath.mdl")
    EffectPreload("Abilities\\Spells\\Orc\\WarStomp\\WarStompCaster.mdl")
    EffectPreload("Abilities\\Spells\\Orc\\EarthQuake\\EarthQuakeTarget.mdl")
    EnableTrigger(gg_trg_Boulder_Throw)
    EnableTrigger(gg_trg_Earth_Shiver)
    EnableTrigger(gg_trg_Learn_Stone_Armor)
    EnableTrigger(gg_trg_Rock_Strike)
endfunction

function InitTrig_Stone_Guard_Load
    gg_trg_Stone_Guard_Load = CreateTrigger()
    TriggerAddAction(gg_trg_Stone_Guard_Load, function Trig_Stone_Guard_Load_Actions)
endfunction
