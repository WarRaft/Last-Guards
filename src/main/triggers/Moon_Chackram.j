trigger gg_trg_Moon_Chackram = null

function Trig_Moon_Chackram_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster
    effect ef
    if LoadBoolean(udg_hash, h, 3) then
        SaveBoolean(udg_hash, h, 3, false)
        ef = LoadEffectHandle(udg_hash, h, 2)
        DestroyEffect(ef)
        TimerStart(t, 5., false, function Trig_Moon_Chackram_Periodic_Actions)
    else
        caster = LoadUnitHandle(udg_hash, h, 1)
        SaveBoolean(udg_hash, GetHandleId(caster), $80, false)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Moon_Chackram_Actions
    unit caster = GetSpellAbilityUnit()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    effect ef = AddSpecialEffectTarget("Effects\\MoonSight_Buff.mdx", caster, "overhead")
    SaveBoolean(udg_hash, GetHandleId(caster), $80, true)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveEffectHandle(udg_hash, h, 2, ef)
    SaveBoolean(udg_hash, h, 3, true)
    TimerStart(t, 3., false, function Trig_Moon_Chackram_Periodic_Actions)
endfunction

function Trig_Moon_Chackram_Conditions returns boolean
    return GetSpellAbilityId() == 'A0NS'
endfunction

function InitTrig_Moon_Chackram
    integer index = 0
    gg_trg_Moon_Chackram = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Moon_Chackram, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Moon_Chackram, Condition(function Trig_Moon_Chackram_Conditions))
    TriggerAddAction(gg_trg_Moon_Chackram, function Trig_Moon_Chackram_Actions)
endfunction
