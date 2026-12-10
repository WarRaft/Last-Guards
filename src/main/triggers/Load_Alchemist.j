trigger gg_trg_Load_Alchemist = null

function Trig_Load_Alchemist_Actions
    AbilityPreload('A0QD', 6)
    AbilityPreload('A0QF', 6)
    AbilityPreload('A0QG', 6)
    AbilityPreload('A0QH', 3)
    AbilityPreload('A0QE', 1)
    AbilityPreload('B058', 1)
    EffectPreload("Effects\\ToxicField.mdx")
    EffectPreload("Abilities\\Spells\\Other\\AcidBomb\\BottleMissile.mdl")
    EffectPreload("Abilities\\Spells\\NightElf\\ManaBurn\\ManaBurnTarget.mdl")
    EffectPreload("Abilities\\Weapons\\PoisonSting\\PoisonStingTarget.mdl")
    EnableTrigger(gg_trg_Toxic_Field)
    EnableTrigger(gg_trg_Poison_Bomb)
    EnableTrigger(gg_trg_Learn_Ogre_Rage)
    EnableTrigger(gg_trg_Potion_of_Growth)
endfunction

function InitTrig_Load_Alchemist
    gg_trg_Load_Alchemist = CreateTrigger()
    TriggerAddAction(gg_trg_Load_Alchemist, function Trig_Load_Alchemist_Actions)
endfunction
