trigger gg_trg_Warden_Load = null

function Trig_SpiritBreaker_Load_Actions
    AbilityPreload('A0OM', 6)
    AbilityPreload('A0OQ', 6)
    AbilityPreload('A0OP', 6)
    AbilityPreload('A0OV', 3)
    AbilityPreload('A0OU', 1)
    AbilityPreload('B04Z', 1)
    AbilityPreload('B050', 1)
    UnitPreload('h00L')
    EffectPreload("Abilities\\Spells\\Orc\\StasisTrap\\StasisTotemTarget.mdl")
    EffectPreload("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodPriest.mdl")
    EffectPreload("Effects\\Nebula.mdx")
    EffectPreload("Effects\\PyroMissle.mdx")
    EffectPreload("Effects\\RedAftershock.mdl")
    EffectPreload("Abilities\\Spells\\Orc\\WarStomp\\WarStompCaster.mdl")
    EffectPreload("Abilities\\Spells\\Orc\\Shockwave\\ShockwaveMissile.mdl")
    EffectPreload("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodKnight.mdl")
    EffectPreload("Effects\\Burning Core.mdx")
    EnableTrigger(gg_trg_Ancient_Communication)
    EnableTrigger(gg_trg_Learn_Power_of_Ancestors)
    EnableTrigger(gg_trg_Switch_Power_of_Ancestors)
    EnableTrigger(gg_trg_Earth_Split)
    EnableTrigger(gg_trg_Ancient_Help)
endfunction

function InitTrig_Warden_Load
    gg_trg_Warden_Load = CreateTrigger()
    TriggerAddAction(gg_trg_Warden_Load, function Trig_SpiritBreaker_Load_Actions)
endfunction
