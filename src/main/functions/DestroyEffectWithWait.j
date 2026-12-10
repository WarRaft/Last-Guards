function DestroyEffectWithWaitActions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    effect ef = LoadEffectHandle(udg_hash, h, 1)
    DestroyEffect(ef)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function DestroyEffectWithWait takes effect ef, real time
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SaveEffectHandle(udg_hash, h, 1, ef)
    TimerStart(t, time, false, function DestroyEffectWithWaitActions)
endfunction
