trigger gg_trg_Guardsman_Load = null

function Trig_Guardsman_Load_Actions
    AbilityPreload('A0EZ', 6)
    AbilityPreload('A0ET', 6)
    AbilityPreload('A0EU', 6)
    AbilityPreload('A0EY', 3)
    AbilityPreload('A0EV', 1)
    AbilityPreload('A0EX', 2)
    AbilityPreload('A0F0', 6)
    AbilityPreload('B02I', 1)
    AbilityPreload('B02J', 1)
    EffectPreload("Abilities\\Weapons\\PhoenixMissile\\Phoenix_Missile_mini.mdl")
    EffectPreload("Abilities\\Spells\\Human\\Defend\\DefendCaster.mdl")
    EffectPreload("Abilities\\Spells\\NightElf\\BattleRoar\\RoarCaster.mdl")
    EffectPreload("Abilities\\Spells\\Orc\\Bloodlust\\BloodlustTarget.mdl")
    EffectPreload("Objects\\Spawnmodels\\Human\\HumanBlood\\BloodElfSpellThiefBlood.mdl")
    EffectPreload("Abilities\\Spells\\Human\\StormBolt\\StormBoltMissile.mdl")
    EnableTrigger(gg_trg_Protective_Stand_Switch)
    EnableTrigger(gg_trg_Learn_Fighting_Skills)
    EnableTrigger(gg_trg_Ram_Board)
    EnableTrigger(gg_trg_Warcry)
endfunction

function InitTrig_Guardsman_Load
    gg_trg_Guardsman_Load = CreateTrigger()
    TriggerAddAction(gg_trg_Guardsman_Load, function Trig_Guardsman_Load_Actions)
endfunction
