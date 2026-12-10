trigger gg_trg_Drenor_Bull_Load = null

function Trig_Drenor_Bull_Load_Actions
    AbilityPreload('A0B1', 6)
    AbilityPreload('A0B0', 6)
    AbilityPreload('A0B2', 6)
    AbilityPreload('A0AZ', 3)
    AbilityPreload('A075', 1)
    AbilityPreload('A0AY', 1)
    EffectPreload("Abilities\\Spells\\Orc\\WarDrums\\DrumsCasterHeal.mdl")
    EffectPreload("Abilities\\Spells\\Orc\\StasisTrap\\StasisTotemTarget.mdl")
    EffectPreload("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodPriest.mdl")
    EffectPreload("Abilities\\Spells\\NightElf\\BattleRoar\\RoarCaster.mdl")
    EffectPreload("Objects\\Spawnmodels\\Human\\HumanBlood\\BloodElfSpellThiefBlood.mdl")
    EffectPreload("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl")
    EnableTrigger(gg_trg_Axe_Throw)
    EnableTrigger(gg_trg_Violent_Roar)
    EnableTrigger(gg_trg_upgrade_Berserk)
    EnableTrigger(gg_trg_Learn_Spell_Rage)
    EnableTrigger(gg_trg_Drenor_Bull_Show_Hint)
    EnableTrigger(gg_trg_Drenor_Bull_Show_Rage)
endfunction

function InitTrig_Drenor_Bull_Load
    gg_trg_Drenor_Bull_Load = CreateTrigger()
    TriggerAddAction(gg_trg_Drenor_Bull_Load, function Trig_Drenor_Bull_Load_Actions)
endfunction
