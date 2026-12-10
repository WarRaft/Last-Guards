trigger gg_trg_Healer_Load = null

function Trig_Healer_Load_Actions
    AbilityPreload('A006', 6)
    AbilityPreload('A04P', 6)
    AbilityPreload('A0AC', 6)
    AbilityPreload('A0AE', 3)
    UnitPreload('h01O')
    AbilityPreload('A0EQ', 6)
    AbilityPreload('A0ER', 6)
    AbilityPreload('A032', 6)
    AbilityPreload('A0A8', 6)
    AbilityPreload('A0AD', 1)
    AbilityPreload('B020', 1)
    AbilityPreload('B022', 1)
    AbilityPreload('B023', 1)
    AbilityPreload('B025', 1)
    AbilityPreload('B028', 1)
    EffectPreload("Abilities\\Spells\\Items\\StaffOfSanctuary\\Staff_Sanctuary_Target.mdl")
    EffectPreload("Abilities\\Spells\\Items\\PotionOfOmniscience\\CrystalBallCaster.mdl")
    EffectPreload("Abilities\\Spells\\Human\\InnerFire\\InnerFireTarget.mdl")
    EffectPreload("Abilities\\Spells\\Other\\ANrm\\ANrmTarget.mdl")
    EffectPreload("Abilities\\Spells\\Human\\HolyBolt\\HolyBoltSpecialArt.mdl")
    EffectPreload("Abilities\\Spells\\Human\\Resurrect\\ResurrectTarget.mdl")
    EffectPreload("war3mapImported\\Curing_Light_Effect.mdx")
    EffectPreload("Abilities\\Spells\\Undead\\ReplenishHealth\\ReplenishHealthCasterOverhead.mdl")
    EffectPreload("Abilities\\Spells\\NightElf\\Tranquility\\Tranquility.mdl")
    EffectPreload("war3mapImported\\Retribution.mdx")
    EnableTrigger(gg_trg_Good_Healing)
    EnableTrigger(gg_trg_Spiritual_Communication)
    EnableTrigger(gg_trg_Curing_Light)
    EnableTrigger(gg_trg_Guardian_Angel)
endfunction

function InitTrig_Healer_Load
    gg_trg_Healer_Load = CreateTrigger()
    TriggerAddAction(gg_trg_Healer_Load, function Trig_Healer_Load_Actions)
endfunction
