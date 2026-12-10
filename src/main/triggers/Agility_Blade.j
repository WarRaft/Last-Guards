trigger gg_trg_Agility_Blade = null

function Trig_Agility_Blade_Remove_Agi_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    integer bonus = LoadInteger(udg_hash, h, 2)
    effect ef = LoadEffectHandle(udg_hash, h, 3)
    effect ef2 = LoadEffectHandle(udg_hash, h, 4)
    integer clearagi = GetHeroAgi(caster, false)
    SetHeroAgi(caster, clearagi - bonus, true)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
    DestroyEffect(ef)
    DestroyEffect(ef2)
endfunction

function Trig_Agility_Blade_Actions
    unit caster = GetSpellAbilityUnit()
    integer agi = GetHeroAgi(caster, true)
    integer clearagi = GetHeroAgi(caster, false)
    integer bonus = R2I(agi / 2)
    effect ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\AcidBomb\\BottleImpact.mdl", caster, "weapon")
    effect ef2 = AddSpecialEffectTarget("Abilities\\Spells\\Other\\Drain\\DrainCaster.mdl", caster, "head")
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SetHeroAgi(caster, clearagi + bonus, true)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveInteger(udg_hash, h, 2, bonus)
    SaveEffectHandle(udg_hash, h, 3, ef)
    SaveEffectHandle(udg_hash, h, 4, ef2)
    TimerStart(t, 7., false, function Trig_Agility_Blade_Remove_Agi_Actions)
endfunction

function Trig_Agility_Blade_Conditions returns boolean
    return GetSpellAbilityId() == 'A0IE'
endfunction

function InitTrig_Agility_Blade
    integer index = 0
    gg_trg_Agility_Blade = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Agility_Blade, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Agility_Blade, Condition(function Trig_Agility_Blade_Conditions))
    TriggerAddAction(gg_trg_Agility_Blade, function Trig_Agility_Blade_Actions)
endfunction
