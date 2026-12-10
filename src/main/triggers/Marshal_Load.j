trigger gg_trg_Marshal_Load = null

function Trig_Marshal_Load_Actions
    AbilityPreload('A0P7', 6)
    AbilityPreload('A0P6', 6)
    AbilityPreload('A0P9', 6)
    AbilityPreload('A0PA', 3)
    UnitPreload('h00K')
    AbilityPreload('A0P8', 6)
    AbilityPreload('B052', 1)
    EffectPreload("Effects\\RedAftershock.mdx")
    EffectPreload("Abilities\\Spells\\Orc\\WarStomp\\WarStompCaster.mdl")
    EffectPreload("Effects\\LightNova.mdl")
    EffectPreload("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodKnight.mdl")
    EffectPreload("Effects\\DivineRage.mdx")
    EffectPreload("Effects\\LifeHigh.mdx")
    EffectPreload("Abilities\\Spells\\Human\\DivineShield\\DivineShieldTarget.mdl")
    EffectPreload("Abilities\\Weapons\\SentinelMissile\\SentinelMissile.mdl")
    EnableTrigger(gg_trg_Strength_Fist)
    EnableTrigger(gg_trg_Fighting_Impact)
    EnableTrigger(gg_trg_Learn_Marshal_Armor)
    EnableTrigger(gg_trg_Illusive_Army)
endfunction

function InitTrig_Marshal_Load
    gg_trg_Marshal_Load = CreateTrigger()
    TriggerAddAction(gg_trg_Marshal_Load, function Trig_Marshal_Load_Actions)
endfunction
