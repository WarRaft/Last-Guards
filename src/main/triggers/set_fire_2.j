trigger gg_trg_set_fire_2 = null

function firess2 returns boolean
    return GetSpellAbilityId() == 'A0GZ' and GetUnitAbilityLevel(GetSpellAbilityUnit(), 'A0GZ') > 1
endfunction

function timeout16
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit u = LoadUnitHandle(udg_hash, h, 43)
    SetUnitAbilityLevel(u, 'A0GZ', 1)
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
endfunction

function fires2
    unit u = GetSpellAbilityUnit()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    UnitRemoveAbility(u, 'A09Y')
    SaveUnitHandle(udg_hash, h, 43, u)
    TimerStart(t, .5, false, function timeout16)
endfunction

function InitTrig_set_fire_2
    gg_trg_set_fire_2 = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_set_fire_2, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_set_fire_2, Condition(function firess2))
    TriggerAddAction(gg_trg_set_fire_2, function fires2)
endfunction
