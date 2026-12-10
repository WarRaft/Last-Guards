function MoveUnit_Timer
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit u = LoadUnitHandle(udg_hash, h, 1)
    real speed = LoadReal(udg_hash, h, 2)
    real speedreduction = LoadReal(udg_hash, h, 3)
    real angle = LoadReal(udg_hash, h, 4)
    integer wait = LoadInteger(udg_hash, h, 7)
    integer wait2 = LoadInteger(udg_hash, h, 8)
    boolean pause = LoadBoolean(udg_hash, h, 9)
    real dist = speed - speedreduction * (wait2 * 2 - wait)
    real x = GetUnitX(u) + dist * Cos(angle * bj_DEGTORAD)
    real y = GetUnitY(u) + dist * Sin(angle * bj_DEGTORAD)
    if IsTerrainPathable(x, y, PATHING_TYPE_FLYABILITY) == false and GetUnitState(u, UNIT_STATE_LIFE) > .405 or LoadReal(udg_hash, h, 5) != .0 then
        if pause then
            SetUnitPosition(u, x, y)
        else
            SetUnitX(u, x)
            SetUnitY(u, y)
        endif
    endif
    if wait == wait2 and LoadReal(udg_hash, h, 5) > .0 then
        SetUnitFlyHeight(u, -LoadReal(udg_hash, h, 5), LoadReal(udg_hash, h, 6))
    endif
    wait = wait - 1
    if wait <= 0 then
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    else
        SaveInteger(udg_hash, h, 7, wait)
    endif
endfunction

function MoveUnit takes unit u, real time, real speed, real speedreduction, real angle, real height, boolean pause
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer wait = R2I(time / .03)
    SaveUnitHandle(udg_hash, h, 1, u)
    SaveReal(udg_hash, h, 2, speed / 33.33)
    if speedreduction != .0 then
        SaveReal(udg_hash, h, 3, speedreduction / 33.33 / 33.33)
    endif
    SaveReal(udg_hash, h, 4, angle)
    if height != .0 then
        UnitAddAbility(u, 'Amrf')
        UnitRemoveAbility(u, 'Amrf')
        SetUnitFlyHeight(u, height, height / (time / 2))
        SaveReal(udg_hash, h, 5, height)
        SaveReal(udg_hash, h, 6, height / (time / 2))
    endif
    SaveInteger(udg_hash, h, 7, wait)
    SaveInteger(udg_hash, h, 8, wait / 2)
    SaveBoolean(udg_hash, h, 9, pause)
    TimerStart(t, .03, true, function MoveUnit_Timer)
endfunction
