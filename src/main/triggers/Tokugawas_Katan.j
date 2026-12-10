trigger gg_trg_Tokugawas_Katan = null

function Trig_Tokugawas_Katan_Remove_Agi_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    integer bonus = LoadInteger(udg_hash, h, 2)
    effect ef = LoadEffectHandle(udg_hash, h, 3)
    effect ef2 = LoadEffectHandle(udg_hash, h, 4)
    integer clearagi = GetHeroAgi(caster, false)
    SetHeroAgi(caster, clearagi - bonus, true)
    SaveBoolean(udg_hash, GetHandleId(caster), 98, false)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
    DestroyEffect(ef)
    DestroyEffect(ef2)
endfunction

function Trig_Tokugawas_Katan_Actions
    unit caster = GetSpellAbilityUnit()
    integer agi = GetHeroAgi(caster, true)
    integer clearagi = GetHeroAgi(caster, false)
    integer bonus = R2I(agi * .7)
    effect ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\AcidBomb\\BottleImpact.mdl", caster, "weapon")
    effect ef2 = AddSpecialEffectTarget("Abilities\\Spells\\Other\\Drain\\DrainCaster.mdl", caster, "head")
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SetHeroAgi(caster, clearagi + bonus, true)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveInteger(udg_hash, h, 2, bonus)
    SaveEffectHandle(udg_hash, h, 3, ef)
    SaveEffectHandle(udg_hash, h, 4, ef2)
    SaveBoolean(udg_hash, GetHandleId(caster), 98, true)
    TimerStart(t, 8., false, function Trig_Tokugawas_Katan_Remove_Agi_Actions)
endfunction

function Trig_Tokugawas_Katan_Conditions returns boolean
    return GetSpellAbilityId() == 'A0LO'
endfunction

function InitTrig_Tokugawas_Katan
    integer index = 0
    gg_trg_Tokugawas_Katan = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Tokugawas_Katan, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Tokugawas_Katan, Condition(function Trig_Tokugawas_Katan_Conditions))
    TriggerAddAction(gg_trg_Tokugawas_Katan, function Trig_Tokugawas_Katan_Actions)
endfunction
