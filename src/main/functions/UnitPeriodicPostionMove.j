function UnitPeriodicPostionMovePeriodic
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit target = LoadUnitHandle(udg_hash, h, 1)
    integer wait = LoadInteger(udg_hash, h, 2)
    SetUnitX(target, GetUnitX(target))
    SetUnitY(target, GetUnitY(target))
    IssueImmediateOrderById(target, $D0004)
    if wait <= 0 then
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    else
        SaveInteger(udg_hash, h, 2, wait - 1)
    endif
endfunction

function UnitPeriodicPostionMove takes unit target, real periodic, real time
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SaveUnitHandle(udg_hash, h, 1, target)
    SaveInteger(udg_hash, h, 2, R2I(time / periodic))
    TimerStart(t, periodic, true, function UnitPeriodicPostionMovePeriodic)
endfunction
