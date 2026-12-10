trigger gg_trg_Water_Elemental_Load = null

function Trig_Water_Elemental_Load_Actions
    AbilityPreload('A071', 6)
    AbilityPreload('A072', 6)
    AbilityPreload('A06Z', 6)
    AbilityPreload('A078', 3)
    AbilityPreload('A06V', 6)
    AbilityPreload('A06X', 1)
    AbilityPreload('A07L', 1)
    AbilityPreload('A07K', 1)
    AbilityPreload('A07J', 1)
    EffectPreload("war3mapImported\\s_WateryAura.mdx")
    EffectPreload("Objects\\Spawnmodels\\Naga\\NagaDeath\\NagaDeath.mdl")
    EffectPreload("war3mapImported\\AquaSpike.mdx")
    EffectPreload("Abilities\\Spells\\Other\\CrushingWave\\CrushingWaveDamage.mdl")
    EffectPreload("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodFootman.mdl")
    UnitPreload('h017')
    UnitPreload('h01D')
    UnitPreload('h01E')
    UnitPreload('h01F')
    UnitPreload('h01G')
    UnitPreload('h01H')
    EnableTrigger(gg_trg_spirits_of_water_dead)
    EnableTrigger(gg_trg_Skill_Gertva)
    EnableTrigger(gg_trg_Opening_Streams)
    EnableTrigger(gg_trg_Tsunami)
    EnableTrigger(gg_trg_Water_Explosion)
endfunction

function InitTrig_Water_Elemental_Load
    gg_trg_Water_Elemental_Load = CreateTrigger()
    TriggerAddAction(gg_trg_Water_Elemental_Load, function Trig_Water_Elemental_Load_Actions)
endfunction
