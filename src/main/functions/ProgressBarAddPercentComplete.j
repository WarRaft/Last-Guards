function ProgressBarAddPercentComplete_Stop_Animation
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit dammi = LoadUnitHandle(udg_hash, h, 1)
    real sum = LoadReal(udg_hash, GetHandleId(dammi), 1)
    integer count = LoadInteger(udg_hash, GetHandleId(dammi), 2)
    real tsum = LoadReal(udg_hash, h, 2)
    integer tcount = LoadInteger(udg_hash, h, 3)
    count = count - tcount
    SaveInteger(udg_hash, GetHandleId(dammi), 2, count)
    tcount = 0
    SaveInteger(udg_hash, h, 3, tcount)
    sum = sum - tsum
    SaveReal(udg_hash, GetHandleId(dammi), 1, sum)
    tsum = .0
    SaveReal(udg_hash, h, 2, tsum)
    if count <= 0 then
        SetUnitTimeScale(dammi, .0)
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
    else
        tsum = sum
        tcount = count
        SaveReal(udg_hash, h, 2, tsum)
        SaveInteger(udg_hash, h, 3, tcount)
        SaveUnitHandle(udg_hash, h, 1, dammi)
        SetUnitTimeScale(dammi, .1 * tsum)
        TimerStart(t, .1, false, function ProgressBarAddPercentComplete_Stop_Animation)
    endif
endfunction

function ProgressBarAddPercentComplete takes unit dammi, real percent
    timer t
    integer h
    real sum = LoadReal(udg_hash, GetHandleId(dammi), 1)
    integer count = LoadInteger(udg_hash, GetHandleId(dammi), 2)
    sum = sum + percent
    count = count + 1
    SaveReal(udg_hash, GetHandleId(dammi), 1, sum)
    SaveInteger(udg_hash, GetHandleId(dammi), 2, count)
    if count <= 1 then
        t = CreateTimer()
        h = GetHandleId(t)
        SaveUnitHandle(udg_hash, h, 1, dammi)
        SaveReal(udg_hash, h, 2, percent)
        SaveInteger(udg_hash, h, 3, 1)
        SetUnitTimeScale(dammi, .1 * percent)
        TimerStart(t, .1, false, function ProgressBarAddPercentComplete_Stop_Animation)
    endif
endfunction
