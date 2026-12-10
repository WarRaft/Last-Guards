trigger gg_trg_Illusionist_Load = null

function Trig_Illusionist_Load_Actions
    AbilityPreload('A0F6', 6)
    AbilityPreload('A0F5', 6)
    AbilityPreload('A0F3', 6)
    AbilityPreload('A0F2', 3)
    AbilityPreload('A0F7', 6)
    AbilityPreload('A0AY', 4)
    AbilityPreload('A0F4', 6)
    AbilityPreload('B02L', 1)
    AbilityPreload('B02K', 1)
    AbilityPreload('B02M', 1)
    EffectPreload("Abilities\\Spells\\Orc\\Devour\\DevourEffectArt.mdl")
    EffectPreload("Abilities\\Spells\\Orc\\MirrorImage\\MirrorImageDeathCaster.mdl")
    EffectPreload("Abilities\\Spells\\Undead\\Curse\\CurseTarget.mdl")
    EffectPreload("Abilities\\Spells\\Orc\\MirrorImage\\MirrorImageMissile.mdl")
    EffectPreload("Abilities\\Spells\\Orc\\MirrorImage\\MirrorImageCaster.mdl")
    EffectPreload("Abilities\\Spells\\Other\\Levelup\\LevelupCaster.mdl")
    EffectPreload("Abilities\\Spells\\Undead\\FreezingBreath\\FreezingBreathMissile.mdl")
    EffectPreload("Abilities\\Spells\\Undead\\DeathandDecay\\DeathandDecayDamage.mdl")
    EffectPreload("Abilities\\Spells\\Undead\\DeathPact\\DeathPactCaster.mdl")
    EffectPreload("Abilities\\Spells\\Undead\\DeathPact\\DeathPactTarget.mdl")
    EnableTrigger(gg_trg_Reflection)
    EnableTrigger(gg_trg_Illusory_Attack)
    EnableTrigger(gg_trg_Summon_Illusions_with_Reflection)
    EnableTrigger(gg_trg_Illusions_with_Phantoms_Dead)
endfunction

function InitTrig_Illusionist_Load
    gg_trg_Illusionist_Load = CreateTrigger()
    TriggerAddAction(gg_trg_Illusionist_Load, function Trig_Illusionist_Load_Actions)
endfunction
