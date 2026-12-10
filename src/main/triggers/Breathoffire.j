trigger gg_trg_Breathoffire = null

function Trig_Breathoffire_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    unit dammi = LoadUnitHandle(udg_hash, h, 2)
    real xt = LoadReal(udg_hash, h, 3)
    real yt = LoadReal(udg_hash, h, 4)
    boolean first = LoadBoolean(udg_hash, h, 5)
    integer order = GetUnitCurrentOrder(caster)
    integer orderId
    orderId = $D0278
    if orderId == 0 then
        orderId = UnitId("channel")
    endif
    if order == orderId then
        IssuePointOrderById(dammi, $D0264, xt, yt)
        if first then
            first = false
            SaveBoolean(udg_hash, h, 5, first)
            TimerStart(t, 1., true, function Trig_Breathoffire_Periodic_Actions)
        endif
    else
        RemoveUnit(dammi)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Breathoffire_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    location loc
    real xt
    real yt
    unit target = GetSpellTargetUnit()
    real angle
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit dammi
    boolean first = true
    if target != null then
        xt = GetUnitX(target)
        yt = GetUnitY(target)
    else
        loc = GetSpellTargetLoc()
        xt = GetLocationX(loc)
        yt = GetLocationY(loc)
    endif
    angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    SetUnitFacing(caster, angle)
    dammi = CreateUnit(GetOwningPlayer(caster), 'h00U', x + 50. * Cos(angle * bj_DEGTORAD), y + 50. * Sin(angle * bj_DEGTORAD), angle)
    UnitAddAbility(dammi, 'A0HM')
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveUnitHandle(udg_hash, h, 2, dammi)
    SaveReal(udg_hash, h, 3, xt)
    SaveReal(udg_hash, h, 4, yt)
    SaveBoolean(udg_hash, h, 5, first)
    TimerStart(t, .04, true, function Trig_Breathoffire_Periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Breathoffire_Conditions returns boolean
    return GetSpellAbilityId() == 'A0HL'
endfunction

function InitTrig_Breathoffire
    integer index = 0
    gg_trg_Breathoffire = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Breathoffire, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Breathoffire, Condition(function Trig_Breathoffire_Conditions))
    TriggerAddAction(gg_trg_Breathoffire, function Trig_Breathoffire_Actions)
endfunction
