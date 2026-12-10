trigger gg_trg_Load_ArchMage = null

function Trig_Load_ArchMage_Actions
    AbilityPreload('A0PP', 6)
    AbilityPreload('A0PM', 6)
    AbilityPreload('A0PJ', 6)
    AbilityPreload('A0PO', 3)
    AbilityPreload('A0PK', 6)
    AbilityPreload('A0PN', 1)
    AbilityPreload('B055', 1)
    AbilityPreload('B054', 1)
    EffectPreload("Effects\\EMPBomb.mdx")
    EffectPreload("Abilities\\Spells\\Orc\\LightningBolt\\LightningBoltMissile.mdl")
    EffectPreload("Effects\\Spirit Orb.mdl")
    EffectPreload("Effects\\SoundTrauma.mdx")
    EffectPreload("Effects\\Fireworksblue.mdx")
    EffectPreload("Abilities\\Weapons\\WingedSerpentMissile\\WingedSerpentMissile.mdl")
    EffectPreload("Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl")
    EffectPreload("Abilities\\Spells\\Human\\ManaFlare\\ManaFlareBoltImpact.mdl")
    EffectPreload("Abilities\\Weapons\\DragonHawkMissile\\DragonHawkMissile.mdl")
    EffectPreload("Effects\\IonCannon.mdl")
    EffectPreload("Abilities\\Spells\\Other\\Silence\\SilenceTarget.mdl")
    EffectPreload("Abilities\\Spells\\Other\\Drain\\ManaDrainCaster.mdl")
    EffectPreload("Abilities\\Weapons\\Bolt\\BoltImpact.mdl")
    EffectPreload("Objects\\Spawnmodels\\NightElf\\NEDeathMedium\\NEDeath.mdl")
    EffectPreload("Effects\\MagicStomp.mdl")
    EnableTrigger(gg_trg_Chain_Lightning)
    EnableTrigger(gg_trg_Magic_Trap)
    EnableTrigger(gg_trg_Remove_Lightning_Form_Dead_Units)
    EnableTrigger(gg_trg_EnergyWave)
    EnableTrigger(gg_trg_Magic_Epicenter)
endfunction

function InitTrig_Load_ArchMage
    gg_trg_Load_ArchMage = CreateTrigger()
    TriggerAddAction(gg_trg_Load_ArchMage, function Trig_Load_ArchMage_Actions)
endfunction
