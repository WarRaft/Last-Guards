trigger gg_trg_Aspect_of_Magic_Protection = null

function Trig_Aspect_of_Magic_Protection_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit target = LoadUnitHandle(udg_hash, GetHandleId(t), 1)
    SaveTimerHandle(udg_hash, GetHandleId(target), $A6, null)
    SaveBoolean(udg_hash, GetHandleId(target), $A5, false)
    DestroyEffect(LoadEffectHandle(udg_hash, h, 2))
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
endfunction

function Trig_Aspect_of_Magic_Protection_Actions
    unit target = GetSpellTargetUnit()
    timer t = LoadTimerHandle(udg_hash, GetHandleId(target), $A6)
    integer h = GetHandleId(t)
    if t == null then
        t = CreateTimer()
        h = GetHandleId(t)
        SaveTimerHandle(udg_hash, GetHandleId(target), $A6, t)
        SaveBoolean(udg_hash, GetHandleId(target), $A5, true)
    else
        DestroyEffect(LoadEffectHandle(udg_hash, GetHandleId(t), 2))
    endif
    SaveUnitHandle(udg_hash, h, 1, target)
    SaveEffectHandle(udg_hash, h, 2, AddSpecialEffectTarget("Effects\\MagicShieldBlue.mdx", target, "origin"))
    TimerStart(t, 6., false, function Trig_Aspect_of_Magic_Protection_Move_Actions)
endfunction

function Trig_Aspect_of_Magic_Protection_Conditions returns boolean
    return GetSpellAbilityId() == 'A09J'
endfunction

function InitTrig_Aspect_of_Magic_Protection
    integer index = 0
    gg_trg_Aspect_of_Magic_Protection = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Aspect_of_Magic_Protection, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Aspect_of_Magic_Protection, Condition(function Trig_Aspect_of_Magic_Protection_Conditions))
    TriggerAddAction(gg_trg_Aspect_of_Magic_Protection, function Trig_Aspect_of_Magic_Protection_Actions)
endfunction
