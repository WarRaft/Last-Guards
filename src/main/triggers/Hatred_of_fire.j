trigger gg_trg_Hatred_of_fire = null

function Trig_Hatred_of_fire_Conditions returns boolean
    return GetSpellAbilityId() == 'A0A0'
endfunction

function timeout11
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit u = LoadUnitHandle(udg_hash, h, 40)
    UnitRemoveAbility(u, 'A0GY')
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
endfunction

function Trig_Hatred_of_fire_Actions
    unit u = GetSpellAbilityUnit()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    TimerStart(t, 12., false, function timeout11)
    SaveUnitHandle(udg_hash, h, 40, u)
endfunction

function InitTrig_Hatred_of_fire
    gg_trg_Hatred_of_fire = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Hatred_of_fire, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Hatred_of_fire, Condition(function Trig_Hatred_of_fire_Conditions))
    TriggerAddAction(gg_trg_Hatred_of_fire, function Trig_Hatred_of_fire_Actions)
endfunction
