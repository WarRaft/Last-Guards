trigger gg_trg_Cocoon_Creation = null

function Trig_Cocoon_periodic_Creation_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit cocoon = LoadUnitHandle(udg_hash, h, 1)
    integer check = LoadInteger(udg_hash, h, 2)
    real scale = .75 + check * .0375
    unit spider
    if check < 20 and GetUnitState(cocoon, UNIT_STATE_LIFE) > .405 then
        check = check + 1
        SaveInteger(udg_hash, h, 2, check)
        SetUnitScale(cocoon, scale, scale, scale)
    else
        if check >= 20 then
            spider = CreateUnit(GetOwningPlayer(cocoon), 'n00R', GetUnitX(cocoon), GetUnitY(cocoon), GetUnitFacing(cocoon))
            IssuePointOrderById(spider, $D000F, GetRectCenterX(gg_rct_cast_magi), GetRectCenterY(gg_rct_cast_magi))
            DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\Demon\\DemonLargeDeathExplode\\DemonLargeDeathExplode.mdl", GetUnitX(cocoon), GetUnitY(cocoon)))
        endif
        KillUnit(cocoon)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Cocoon_Creation_Actions
    unit spider = GetDyingUnit()
    real x = GetUnitX(spider)
    real y = GetUnitY(spider)
    unit cocoon = CreateUnit(GetOwningPlayer(spider), 'n011', x, y, GetRandomReal(.0, 360.))
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer check = 0
    DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\Demon\\DemonLargeDeathExplode\\DemonLargeDeathExplode.mdl", x, y))
    SaveUnitHandle(udg_hash, h, 1, cocoon)
    SaveInteger(udg_hash, h, 2, check)
    TimerStart(t, .5, true, function Trig_Cocoon_periodic_Creation_Actions)
endfunction

function Trig_Cocoon_Creation_Conditions returns boolean
    return GetUnitTypeId(GetDyingUnit()) == 'n00R' and GetRandomInt(1, 3) == 1
endfunction

function InitTrig_Cocoon_Creation
    integer index = 0
    gg_trg_Cocoon_Creation = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Cocoon_Creation, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Cocoon_Creation, Condition(function Trig_Cocoon_Creation_Conditions))
    TriggerAddAction(gg_trg_Cocoon_Creation, function Trig_Cocoon_Creation_Actions)
endfunction
