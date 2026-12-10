trigger gg_trg_Paladin_Load = null

function Trig_Paladin_Load_Actions
    AbilityPreload('A0M6', 6)
    AbilityPreload('A0M7', 6)
    AbilityPreload('A0M8', 6)
    AbilityPreload('A0MA', 3)
    AbilityPreload('A0M9', 6)
    AbilityPreload('B04G', 1)
    AbilityPreload('B04H', 1)
    EffectPreload("Effects\\Consecrate.mdx")
    EffectPreload("Effects\\Holy Nova.mdx")
    EffectPreload("Effects\\HolyArmor.MDX")
    EffectPreload("Effects\\HolyAurora.MDX")
    EffectPreload("Effects\\HolyAwakening.mdx")
    EffectPreload("Effects\\HolyPhoenixMissle.mdx")
    EffectPreload("Effects\\DivineRage.mdx")
    EffectPreload("Effects\\HolySpiral.MDX")
    EffectPreload("Effects\\LifeHigh.mdx")
    EffectPreload("Effects\\LightNova.mdx")
    EffectPreload("Effects\\MegaHeal.mdx")
    EffectPreload("Effects\\OrbLightX.mdx")
    EffectPreload("Effects\\RunicShield.mdx")
    EnableTrigger(gg_trg_Spiral_of_Light)
    EnableTrigger(gg_trg_Keeper_Seal)
    EnableTrigger(gg_trg_Light_Hammer)
    EnableTrigger(gg_trg_God_Hand)
endfunction

function InitTrig_Paladin_Load
    gg_trg_Paladin_Load = CreateTrigger()
    TriggerAddAction(gg_trg_Paladin_Load, function Trig_Paladin_Load_Actions)
endfunction
