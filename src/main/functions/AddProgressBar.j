function AddProgressBarMovingPeriodic
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit target = LoadUnitHandle(udg_hash, h, 1)
    unit dammi = LoadUnitHandle(udg_hash, h, 2)
    boolean dead
    if GetUnitState(dammi, UNIT_STATE_LIFE) > .405 and dammi != null then
        if GetUnitState(target, UNIT_STATE_LIFE) > .405 then
            SetUnitPosition(dammi, GetUnitX(target), GetUnitY(target))
            dead = LoadBoolean(udg_hash, h, 3)
            if dead then
                SetUnitVertexColor(dammi, LoadInteger(udg_hash, h, 4), LoadInteger(udg_hash, h, 5), LoadInteger(udg_hash, h, 6), $FF)
                SaveBoolean(udg_hash, h, 3, false)
            endif
        else
            dead = LoadBoolean(udg_hash, h, 3)
            if dead == false then
                SetUnitVertexColor(dammi, LoadInteger(udg_hash, h, 4), LoadInteger(udg_hash, h, 5), LoadInteger(udg_hash, h, 6), 0)
                SaveBoolean(udg_hash, h, 3, true)
            endif
        endif
    else
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
    endif
endfunction

function AddProgressBar takes unit target, real height, real size, real time, boolean move, boolean auto, integer hand, integer red, integer green, integer blue
    unit dammi = CreateUnit(GetOwningPlayer(target), 'h00B', GetUnitX(target), GetUnitY(target), 270.)
    timer t
    integer h
    SetUnitX(dammi, GetUnitX(target))
    SetUnitY(dammi, GetUnitY(target))
    UnitAddAbility(dammi, 'Amrf')
    UnitRemoveAbility(dammi, 'Amrf')
    SetUnitFlyHeight(dammi, height, .0)
    SetUnitScale(dammi, size, size, size)
    SetUnitVertexColor(dammi, red, green, blue, $FF)
    SetUnitAnimation(dammi, "birth")
    SaveUnitHandle(udg_hash, GetHandleId(target), hand, dammi)
    if auto then
        SetUnitTimeScale(dammi, 1. / time)
        UnitApplyTimedLife(dammi, 'BTLF', time)
    else
        SetUnitTimeScale(dammi, .0)
    endif
    if move then
        t = CreateTimer()
        h = GetHandleId(t)
        SaveUnitHandle(udg_hash, h, 1, target)
        SaveUnitHandle(udg_hash, h, 2, dammi)
        SaveBoolean(udg_hash, h, 3, false)
        SaveInteger(udg_hash, h, 4, red)
        SaveInteger(udg_hash, h, 5, green)
        SaveInteger(udg_hash, h, 6, blue)
        TimerStart(t, .03, true, function AddProgressBarMovingPeriodic)
    endif
endfunction
