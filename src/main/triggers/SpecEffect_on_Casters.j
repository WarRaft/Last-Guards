trigger gg_trg_SpecEffect_on_Casters = null

function Trig_SpecEffect_on_Casters_Animation_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster1 = LoadUnitHandle(udg_hash, h, 1)
    unit caster2 = LoadUnitHandle(udg_hash, h, 2)
    if GetUnitState(caster1, UNIT_STATE_LIFE) > .405 or GetUnitState(caster2, UNIT_STATE_LIFE) > .405 then
        if GetUnitState(caster1, UNIT_STATE_LIFE) > .405 then
            SetUnitAnimation(caster1, "spell")
        else
            RemoveSavedHandle(udg_hash, h, 1)
        endif
        if GetUnitState(caster2, UNIT_STATE_LIFE) > .405 then
            SetUnitAnimation(caster2, "spell")
        else
            RemoveSavedHandle(udg_hash, h, 2)
        endif
    else
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_SpecEffect_on_Casters_Actions
    unit array u
    timer array t
    integer array h
    real array time
    u[1] = gg_unit_o003_0028
    u[2] = gg_unit_h01K_0109
    u[3] = gg_unit_e002_0108
    u[4] = gg_unit_n00Y_0101
    u[5] = gg_unit_o003_0027
    u[6] = gg_unit_h01K_0100
    u[7] = gg_unit_e002_0106
    u[8] = gg_unit_n00Y_0102
    t[1] = CreateTimer()
    h[1] = GetHandleId(t[1])
    t[2] = CreateTimer()
    h[2] = GetHandleId(t[2])
    t[3] = CreateTimer()
    h[3] = GetHandleId(t[3])
    t[4] = CreateTimer()
    h[4] = GetHandleId(t[4])
    time[1] = .867
    time[2] = 1.33
    time[3] = 2.666
    time[4] = 1.167
    SaveUnitHandle(udg_hash, h[1], 1, u[1])
    SaveUnitHandle(udg_hash, h[1], 2, u[5])
    SaveReal(udg_hash, h[1], 3, time[1])
    SaveUnitHandle(udg_hash, h[2], 1, u[2])
    SaveUnitHandle(udg_hash, h[2], 2, u[6])
    SaveReal(udg_hash, h[2], 3, time[2])
    SaveUnitHandle(udg_hash, h[3], 1, u[3])
    SaveUnitHandle(udg_hash, h[3], 2, u[7])
    SaveReal(udg_hash, h[3], 3, time[3])
    SaveUnitHandle(udg_hash, h[4], 1, u[4])
    SaveUnitHandle(udg_hash, h[4], 2, u[8])
    SaveReal(udg_hash, h[4], 3, time[4])
    TimerStart(t[1], time[1], true, function Trig_SpecEffect_on_Casters_Animation_Actions)
    TimerStart(t[2], time[2], true, function Trig_SpecEffect_on_Casters_Animation_Actions)
    TimerStart(t[3], time[3], true, function Trig_SpecEffect_on_Casters_Animation_Actions)
    TimerStart(t[4], time[4], true, function Trig_SpecEffect_on_Casters_Animation_Actions)
    u[1] = null
    u[2] = null
    u[3] = null
    u[4] = null
    u[5] = null
    u[6] = null
    u[7] = null
    u[8] = null
    t[1] = null
    t[2] = null
    t[3] = null
    t[4] = null
endfunction

function InitTrig_SpecEffect_on_Casters
    gg_trg_SpecEffect_on_Casters = CreateTrigger()
    TriggerRegisterTimerEvent(gg_trg_SpecEffect_on_Casters, .0, false)
    TriggerAddAction(gg_trg_SpecEffect_on_Casters, function Trig_SpecEffect_on_Casters_Actions)
endfunction
