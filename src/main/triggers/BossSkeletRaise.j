trigger gg_trg_BossSkeletRaise = null

function Trig_BossSkeletRaise2sec_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 20)
    unit skelet
    integer lop = 0
    real xr = GetRectCenterX(gg_rct_cast_magi)
    real yr = GetRectCenterY(gg_rct_cast_magi)
    PauseUnit(caster, false)
    SetUnitTimeScale(caster, 1.)
    if GetUnitState(caster, UNIT_STATE_LIFE) >= .405 then
        SetUnitAnimation(caster, "stand")
        IssuePointOrderById(caster, $D000F, xr, yr)
    endif
    loop
        exitwhen lop > $F
        skelet = LoadUnitHandle(udg_hash, h, lop)
        PauseUnit(skelet, false)
        if GetUnitState(skelet, UNIT_STATE_LIFE) >= .405 then
            SetUnitAnimation(skelet, "stand")
            IssuePointOrderById(skelet, $D000F, xr, yr)
        endif
        skelet = null
        lop = lop + 1
    endloop
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_BossSkeletRaiseMiniWait_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 20)
    player p = GetOwningPlayer(caster)
    unit target = LoadUnitHandle(udg_hash, h, 21)
    real x = GetUnitX(target)
    real y = GetUnitY(target)
    integer lop = 0
    unit skelet
    SetUnitAnimationByIndex(caster, 3)
    SetUnitTimeScale(caster, 3.25)
    PauseUnit(caster, true)
    loop
        exitwhen lop > $F
        skelet = CreateUnit(p, 'u001', x + 250. * Cos(lop * 22.5 * bj_DEGTORAD), y + 250. * Sin(lop * 22.5 * bj_DEGTORAD), $B4 + lop * 22.5)
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl", x + 250. * Cos(lop * 22.5 * bj_DEGTORAD), y + 250. * Sin(lop * 22.5 * bj_DEGTORAD)))
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Undead\\RaiseSkeletonWarrior\\RaiseSkeleton.mdl", x + 250. * Cos(lop * 22.5 * bj_DEGTORAD), y + 250. * Sin(lop * 22.5 * bj_DEGTORAD)))
        SetUnitAnimation(skelet, "Birth")
        PauseUnit(skelet, true)
        SaveUnitHandle(udg_hash, h, lop, skelet)
        skelet = null
        lop = lop + 1
    endloop
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl", x, y))
    TimerStart(t, 2.33, false, function Trig_BossSkeletRaise2sec_Actions)
endfunction

function Trig_BossSkeletRaise_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SaveUnitHandle(udg_hash, h, 20, caster)
    SaveUnitHandle(udg_hash, h, 21, target)
    TimerStart(t, .3, false, function Trig_BossSkeletRaiseMiniWait_Actions)
endfunction

function Trig_BossSkeletRaise_Conditions returns boolean
    return GetSpellAbilityId() == 'A07M'
endfunction

function InitTrig_BossSkeletRaise
    integer index = 0
    gg_trg_BossSkeletRaise = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_BossSkeletRaise, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_BossSkeletRaise, Condition(function Trig_BossSkeletRaise_Conditions))
    TriggerAddAction(gg_trg_BossSkeletRaise, function Trig_BossSkeletRaise_Actions)
endfunction
