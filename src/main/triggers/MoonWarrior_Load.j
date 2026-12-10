trigger gg_trg_MoonWarrior_Load = null

function Trig_MoonWarrior_Load_Actions
    AbilityPreload('A0NR', 6)
    AbilityPreload('A0NS', 6)
    AbilityPreload('A0NT', 6)
    AbilityPreload('A0NV', 3)
    AbilityPreload('A0NU', 1)
    AbilityPreload('B04R', 1)
    UnitPreload('h00H')
    UnitPreload('I010')
    EffectPreload("Effects\\CosmicTouch.MDX")
    EffectPreload("Effects\\BlueGlaivie.mdl")
    EffectPreload("Abilities\\Weapons\\SentinelMissile\\SentinelMissile.mdl")
    EffectPreload("Effects\\SoundTrauma.mdl")
    EffectPreload("Effects\\StarfallCaster.mdl")
    EffectPreload("Effects\\StarfallTarget2.mdl")
    EffectPreload("Abilities\\Spells\\NightElf\\Starfall\\StarfallCaster.mdl")
    EffectPreload("Effects\\Nebula.mdl")
    EffectPreload("Abilities\\Spells\\Human\\Thunderclap\\ThunderClapCaster.mdl")
    EffectPreload("Abilities\\Spells\\Undead\\DeathandDecay\\DeathandDecayDamage.mdl")
    EffectPreload("Abilities\\Spells\\Undead\\DeathandDecay\\DeathandDecayTarget.mdl")
    EffectPreload("Effects\\MoonSight_Buff.mdx")
    EffectPreload("Effects\\HolyBlessing.mdl")
    EnableTrigger(gg_trg_Falling_Star)
    EnableTrigger(gg_trg_Moon_Chackram)
    EnableTrigger(gg_trg_Moon_Wind)
    EnableTrigger(gg_trg_Night_Heart)
endfunction

function InitTrig_MoonWarrior_Load
    gg_trg_MoonWarrior_Load = CreateTrigger()
    TriggerAddAction(gg_trg_MoonWarrior_Load, function Trig_MoonWarrior_Load_Actions)
endfunction
