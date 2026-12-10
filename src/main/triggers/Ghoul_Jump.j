trigger gg_trg_Ghoul_Jump = null

function Trig_Ghoul_Jump_Move_Dest_Actions
    KillDestructable(GetEnumDestructable())
endfunction

function Trig_Ghoul_Jump_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    integer wait = LoadInteger(udg_hash, h, 5)
    real face = LoadReal(udg_hash, h, 6)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    rect r
    if wait > 0 and GetUnitState(caster, UNIT_STATE_LIFE) > .405 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 5, wait)
        SetUnitFacing(caster, face)
    else
        SetUnitAnimation(caster, "stand")
        r = Rect(x - 100., y - 100., x + 100., y + 100.)
        EnumDestructablesInRect(r, null, function Trig_Ghoul_Jump_Move_Dest_Actions)
        SetUnitPathing(caster, true)
        SetUnitTimeScale(caster, 1.)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
        RemoveRect(r)
    endif
endfunction

function Trig_Ghoul_Jump_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real angle
    location loc
    real tx
    real ty
    real dist
    real time
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SetUnitAnimation(caster, "stand")
    SetUnitPathing(caster, false)
    SetUnitAnimationByIndex(caster, $A)
    if target == null then
        loc = GetSpellTargetLoc()
        tx = GetLocationX(loc)
        ty = GetLocationY(loc)
    else
        tx = GetUnitX(target)
        ty = GetUnitY(target)
    endif
    angle = bj_RADTODEG * Atan2(ty - y, tx - x)
    dist = SquareRoot((tx - x) * (tx - x) + (ty - y) * (ty - y))
    time = dist / 500.
    SetUnitTimeScale(caster, 1 / time)
    MoveUnit(caster, time, 500., .0, angle, dist / 3, true)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveInteger(udg_hash, h, 5, R2I(dist / 15.))
    SaveReal(udg_hash, h, 6, angle)
    TimerStart(t, .03, true, function Trig_Ghoul_Jump_Move_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Ghoul_Jump_Conditions returns boolean
    return GetSpellAbilityId() == 'A0NH'
endfunction

function InitTrig_Ghoul_Jump
    integer index = 0
    gg_trg_Ghoul_Jump = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Ghoul_Jump, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Ghoul_Jump, Condition(function Trig_Ghoul_Jump_Conditions))
    TriggerAddAction(gg_trg_Ghoul_Jump, function Trig_Ghoul_Jump_Actions)
endfunction
