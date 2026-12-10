trigger gg_trg_RedMarkToUnit = null

function Trig_RedMarkToUnit_Periodic_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit u = LoadUnitHandle(udg_hash, h, 1)
    unit mark = LoadUnitHandle(udg_hash, h, 2)
    if GetUnitState(u, UNIT_STATE_LIFE) > .405 then
        SetUnitX(mark, GetUnitX(u))
        SetUnitY(mark, GetUnitY(u))
    else
        RemoveUnit(mark)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_RedMarkToUnit_Actions
    unit u = GetEnteringUnit()
    integer id = GetUnitTypeId(u)
    unit mark
    timer t
    integer h
    if IsUnitIllusion(u) == false and id == 'n00K' or id == 'n00O' or id == 'u008' or id == 'n00V' or id == 'u00C' or id == 'n015' or id == 'n019' or id == 'n01C' or id == 'n009' or id == 'n00E' or id == 'N000' or id == 'N00J' then
        mark = CreateUnit(Player($B), 'n01M', GetUnitX(u), GetUnitY(u), .0)
        SetUnitPathing(mark, false)
        t = CreateTimer()
        h = GetHandleId(t)
        SaveUnitHandle(udg_hash, h, 1, u)
        SaveUnitHandle(udg_hash, h, 2, mark)
        TimerStart(t, .1, true, function Trig_RedMarkToUnit_Periodic_Move_Actions)
    endif
endfunction

function InitTrig_RedMarkToUnit
    region rectRegion = CreateRegion()
    gg_trg_RedMarkToUnit = CreateTrigger()
    RegionAddRect(rectRegion, bj_mapInitialPlayableArea)
    TriggerRegisterEnterRegion(gg_trg_RedMarkToUnit, rectRegion, null)
    TriggerAddAction(gg_trg_RedMarkToUnit, function Trig_RedMarkToUnit_Actions)
endfunction
