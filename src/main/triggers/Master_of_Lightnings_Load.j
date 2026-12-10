trigger gg_trg_Master_of_Lightnings_Load = null

function Trig_Master_of_Lightnings_Load_Actions
    AbilityPreload('A07N', 6)
    AbilityPreload('A07O', 6)
    AbilityPreload('A07Q', 6)
    AbilityPreload('A07P', 3)
    AbilityPreload('A07S', 6)
    EffectPreload("Abilities\\Spells\\Human\\Thunderclap\\ThunderClapCaster.mdl")
    EffectPreload("Abilities\\Spells\\Orc\\LightningBolt\\LightningBoltMissile.mdl")
    EffectPreload("Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl")
    EffectPreload("Abilities\\Spells\\Items\\AIlb\\AIlbTarget.mdl")
    EffectPreload("Abilities\\Weapons\\Bolt\\BoltImpact.mdl")
    EffectPreload("Abilities\\Spells\\Items\\AIlb\\AIlbSpecialArt.mdl")
    EffectPreload("Abilities\\Spells\\Orc\\LightningShield\\LightningShieldBuff.mdl")
    EffectPreload("war3mapImported\\OutlandStorm.mdx")
    EffectPreload("Abilities\\Spells\\Orc\\Purge\\PurgeBuffTarget.mdl")
    EffectPreload("Abilities\\Spells\\Orc\\LightningShield\\LightningShieldTarget.mdl")
    EnableTrigger(gg_trg_Thundercloud)
    EnableTrigger(gg_trg_Power_of_Lightnings)
    EnableTrigger(gg_trg_Electric_Field)
    EnableTrigger(gg_trg_Storm)
endfunction

function InitTrig_Master_of_Lightnings_Load
    gg_trg_Master_of_Lightnings_Load = CreateTrigger()
    TriggerAddAction(gg_trg_Master_of_Lightnings_Load, function Trig_Master_of_Lightnings_Load_Actions)
endfunction
