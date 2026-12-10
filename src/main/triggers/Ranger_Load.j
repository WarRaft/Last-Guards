trigger gg_trg_Ranger_Load = null

function Trig_Ranger_Load_Actions
    AbilityPreload('A0EE', 6)
    AbilityPreload('A0ED', 4)
    AbilityPreload('A0EF', 1)
    AbilityPreload('A0EH', 6)
    AbilityPreload('A0EK', 6)
    AbilityPreload('A0EL', 6)
    AbilityPreload('A0EG', 6)
    AbilityPreload('A0EN', 6)
    AbilityPreload('A0EO', 1)
    AbilityPreload('A0EP', 3)
    AbilityPreload('A0EM', 6)
    AbilityPreload('A0EI', 6)
    AbilityPreload('A0EJ', 6)
    EffectPreload("Abilities\\Spells\\Other\\BreathOfFire\\BreathOfFireDamage.mdl")
    EffectPreload("Abilities\\Spells\\Other\\FrostDamage\\FrostDamage.mdl")
    EffectPreload("Abilities\\Weapons\\ZigguratFrostMissile\\ZigguratFrostMissile.mdl")
    EffectPreload("Abilities\\Spells\\Undead\\Curse\\CurseTarget.mdl")
    EffectPreload("Abilities\\Weapons\\RedDragonBreath\\RedDragonMissile.mdl")
    EffectPreload("Abilities\\Weapons\\FrostWyrmMissile\\FrostWyrmMissile.mdl")
    EffectPreload("Abilities\\Spells\\Undead\\OrbOfDeath\\AnnihilationMissile.mdl")
    EffectPreload("Abilities\\Weapons\\SearingArrow\\SearingArrowMissile.mdl")
    EffectPreload("Abilities\\Weapons\\ColdArrow\\ColdArrowMissile.mdl")
    EffectPreload("Abilities\\Spells\\Other\\BlackArrow\\BlackArrowMissile.mdl")
    EffectPreload("Abilities\\Spells\\Other\\Drain\\ManaDrainCaster.mdl")
    EnableTrigger(gg_trg_MultiShotSwitch)
    EnableTrigger(gg_trg_Learn_Release_of_Arrows)
    EnableTrigger(gg_trg_Release_of_Arrows)
    EnableTrigger(gg_trg_Dexterity_of_the_Ranger)
endfunction

function InitTrig_Ranger_Load
    gg_trg_Ranger_Load = CreateTrigger()
    TriggerAddAction(gg_trg_Ranger_Load, function Trig_Ranger_Load_Actions)
endfunction
