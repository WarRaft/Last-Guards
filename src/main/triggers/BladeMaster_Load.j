trigger gg_trg_BladeMaster_Load = null

function Trig_BladeMaster_Load_Actions
    AbilityPreload('A0FG', 6)
    AbilityPreload('A0FH', 6)
    AbilityPreload('A0FF', 6)
    AbilityPreload('A0G2', 3)
    AbilityPreload('A0G1', 4)
    AbilityPreload('A0G3', 1)
    AbilityPreload('A0GH', 1)
    AbilityPreload('B02W', 1)
    AbilityPreload('B02X', 1)
    EffectPreload("Abilities\\Weapons\\PhoenixMissile\\Phoenix_Missile_mini.mdl")
    EffectPreload("Abilities\\Weapons\\ZigguratMissile\\ZigguratMissile.mdl")
    EffectPreload("Abilities\\Spells\\Other\\Stampede\\StampedeMissileDeath.mdl")
    EffectPreload("Abilities\\Spells\\Human\\Thunderclap\\ThunderClapCaster.mdl")
    EffectPreload("Abilities\\Weapons\\PhoenixMissile\\Phoenix_Missile.mdl")
    EffectPreload("Abilities\\Spells\\NightElf\\Blink\\BlinkCaster.mdl")
    EffectPreload("Objects\\Spawnmodels\\Human\\HumanBlood\\BloodElfSpellThiefBlood.mdl")
    EffectPreload("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodMortarTeam.mdl")
    EffectPreload("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodFootman.mdl")
    EnableTrigger(gg_trg_Dissection)
    EnableTrigger(gg_trg_Whirlwind)
    EnableTrigger(gg_trg_Imboweling)
endfunction

function InitTrig_BladeMaster_Load
    gg_trg_BladeMaster_Load = CreateTrigger()
    TriggerAddAction(gg_trg_BladeMaster_Load, function Trig_BladeMaster_Load_Actions)
endfunction
