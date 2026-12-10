trigger gg_trg_BeetleCorpseBurrow = null

function Trig_BeetleCorpseBurrowAttackBase_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit beetle = LoadUnitHandle(udg_hash, h, 1)
    IssuePointOrderById(beetle, $D000F, GetRectCenterX(gg_rct_cast_magi), GetRectCenterY(gg_rct_cast_magi))
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_BeetleCorpseBurrowPeriodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit beetle = LoadUnitHandle(udg_hash, h, 1)
    SetUnitState(beetle, UNIT_STATE_MANA, GetUnitState(beetle, UNIT_STATE_MANA) + 60.)
    IssueImmediateOrderById(beetle, $D0236)
    DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\Undead\\ImpaleTargetDust\\ImpaleTargetDust.mdl", GetUnitX(beetle), GetUnitY(beetle)))
    TimerStart(t, 1.75, false, function Trig_BeetleCorpseBurrowAttackBase_Actions)
endfunction

function Trig_BeetleCorpseBurrow_Actions
    unit beetle = GetSpellAbilityUnit()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SaveUnitHandle(udg_hash, h, 1, beetle)
    DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\Undead\\ImpaleTargetDust\\ImpaleTargetDust.mdl", GetUnitX(beetle), GetUnitY(beetle)))
    TimerStart(t, GetRandomReal(3.5, 7.5), false, function Trig_BeetleCorpseBurrowPeriodic_Actions)
endfunction

function Trig_BeetleCorpseBurrow_Conditions returns boolean
    return (GetSpellAbilityId() == 'A07Z' and GetUnitTypeId(GetSpellAbilityUnit()) == 'u004') or (GetSpellAbilityId() == 'A081' and GetUnitTypeId(GetSpellAbilityUnit()) == 'u00D')
endfunction

function InitTrig_BeetleCorpseBurrow
    integer index = 0
    gg_trg_BeetleCorpseBurrow = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_BeetleCorpseBurrow, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_BeetleCorpseBurrow, Condition(function Trig_BeetleCorpseBurrow_Conditions))
    TriggerAddAction(gg_trg_BeetleCorpseBurrow, function Trig_BeetleCorpseBurrow_Actions)
endfunction
