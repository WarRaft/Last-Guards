trigger gg_trg_Holes_Of_Grave_Diggers_Cast = null

function Trig_Holes_Of_Grave_Diggers_AttackBase_Actions
    timer tsp = GetExpiredTimer()
    integer hsp = GetHandleId(tsp)
    unit spider = LoadUnitHandle(udg_hash, hsp, 1)
    SetUnitAnimation(spider, "stand")
    SetUnitMoveSpeed(spider, GetUnitDefaultMoveSpeed(spider))
    IssuePointOrderById(spider, $D000F, GetRectCenterX(gg_rct_cast_magi), GetRectCenterY(gg_rct_cast_magi))
    FlushChildHashtable(udg_hash, hsp)
    DestroyTimer(tsp)
endfunction

function Trig_Holes_Of_Grave_Diggers_periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    real x = LoadReal(udg_hash, h, 1)
    real y = LoadReal(udg_hash, h, 2)
    unit hole = LoadUnitHandle(udg_hash, h, 3)
    unit dammi
    effect ef
    integer check = LoadInteger(udg_hash, h, 6)
    player p = LoadPlayerHandle(udg_hash, h, 7)
    unit spider
    timer tsp
    integer hsp
    if GetUnitState(hole, UNIT_STATE_LIFE) > .405 and check > 0 then
        check = check - 1
        SaveInteger(udg_hash, h, 6, check)
        tsp = CreateTimer()
        hsp = GetHandleId(tsp)
        spider = CreateUnit(p, 'u00D', x, y, GetRandomReal(.0, 360.))
        SetUnitAnimationByIndex(spider, 9)
        SetUnitMoveSpeed(spider, .0)
        SaveUnitHandle(udg_hash, hsp, 1, spider)
        TimerStart(tsp, 1., false, function Trig_Holes_Of_Grave_Diggers_AttackBase_Actions)
    else
        dammi = LoadUnitHandle(udg_hash, h, 4)
        ef = LoadEffectHandle(udg_hash, h, 5)
        DestroyEffect(ef)
        KillUnit(dammi)
        KillUnit(hole)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Holes_Of_Grave_Diggers_Cast_Actions
    unit caster = GetSpellAbilityUnit()
    location loc = GetSpellTargetLoc()
    real x = GetLocationX(loc)
    real y = GetLocationY(loc)
    unit hole = CreateUnit(GetOwningPlayer(caster), 'u00H', x, y, GetRandomReal(.0, 360.))
    unit dammi = CreateUnit(GetOwningPlayer(caster), 'h00U', x, y, .0)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    effect ef
    integer check = $A
    SetUnitAnimationByIndex(hole, 8)
    SetUnitScale(dammi, 2., 2., 2.)
    SetUnitVertexColor(dammi, $C8, $C8, $C8, $AF)
    ef = AddSpecialEffectTarget("Abilities\\Spells\\Undead\\Web\\WebTarget.mdl", dammi, "chest")
    SaveReal(udg_hash, h, 1, x)
    SaveReal(udg_hash, h, 2, y)
    SaveUnitHandle(udg_hash, h, 3, hole)
    SaveUnitHandle(udg_hash, h, 4, dammi)
    SaveEffectHandle(udg_hash, h, 5, ef)
    SaveInteger(udg_hash, h, 6, check)
    SavePlayerHandle(udg_hash, h, 7, GetOwningPlayer(caster))
    TimerStart(t, 1.5, true, function Trig_Holes_Of_Grave_Diggers_periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Holes_Of_Grave_Diggers_Cast_Conditions returns boolean
    return GetSpellAbilityId() == 'A0E2'
endfunction

function InitTrig_Holes_Of_Grave_Diggers_Cast
    integer index = 0
    gg_trg_Holes_Of_Grave_Diggers_Cast = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Holes_Of_Grave_Diggers_Cast, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Holes_Of_Grave_Diggers_Cast, Condition(function Trig_Holes_Of_Grave_Diggers_Cast_Conditions))
    TriggerAddAction(gg_trg_Holes_Of_Grave_Diggers_Cast, function Trig_Holes_Of_Grave_Diggers_Cast_Actions)
endfunction
