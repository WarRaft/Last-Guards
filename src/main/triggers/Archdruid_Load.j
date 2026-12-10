trigger gg_trg_Archdruid_Load = null

function Trig_Archdruid_Load_Actions
    AbilityPreload('A0MN', 6)
    AbilityPreload('A0MP', 6)
    AbilityPreload('A0MQ', 6)
    AbilityPreload('A0MS', 3)
    AbilityPreload('A0MT', 3)
    AbilityPreload('A0MO', 1)
    AbilityPreload('A0MR', 6)
    AbilityPreload('B04M', 1)
    AbilityPreload('B04K', 1)
    AbilityPreload('B04L', 1)
    UnitPreload('e006')
    EffectPreload("Abilities\\Spells\\NightElf\\EntanglingRoots\\EntanglingRootsTarget.mdl")
    EffectPreload("Effects\\Earth_Attach.mdx")
    EffectPreload("Abilities\\Spells\\Other\\Drain\\DrainTarget.mdl")
    EffectPreload("Effects\\Power_Orb.mdl")
    EffectPreload("Effects\\Healing Touch.mdl")
    EffectPreload("Effects\\SoulshotC-gradeTarget.mdl")
    EffectPreload("Effects\\naturebeam.mdl")
    EffectPreload("Effects\\AncientExplode.mdx")
    EffectPreload("Effects\\NatureBlessing.mdl")
    EffectPreload("Effects\\LifeWave.mdl")
    EffectPreload("Abilities\\Weapons\\GreenDragonMissile\\GreenDragonMissile.mdl")
    EffectPreload("Effects\\PlasmaMissileGreen.mdl")
    EffectPreload("Effects\\GreenHeal.mdl")
    EffectPreload("Abilities\\Spells\\NightElf\\Tranquility\\Tranquility.mdl")
    EffectPreload("Effects\\EarthNova.mdl")
    EnableTrigger(gg_trg_Energy_of_Nature)
    EnableTrigger(gg_trg_Life_Chain)
    EnableTrigger(gg_trg_Ent_Creation)
    EnableTrigger(gg_trg_Nature_Wrath)
endfunction

function InitTrig_Archdruid_Load
    gg_trg_Archdruid_Load = CreateTrigger()
    TriggerAddAction(gg_trg_Archdruid_Load, function Trig_Archdruid_Load_Actions)
endfunction
