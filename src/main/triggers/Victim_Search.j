trigger gg_trg_Victim_Search = null

function Trig_Victim_Search_Stand2_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    integer addas = LoadInteger(udg_hash, h, 2)
    if GetUnitState(caster, UNIT_STATE_LIFE) > .405 and caster != null then
        SetAttackSpeedAbilityLevel(caster, -addas)
    endif
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Victim_Search_Stand_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    integer addas = LoadInteger(udg_hash, h, 2)
    unit dammi = CreateUnit(GetOwningPlayer(caster), 'h00U', GetUnitX(caster), GetUnitY(caster), 270.)
    real wait = 10.
    if GetUnitState(caster, UNIT_STATE_LIFE) > .405 and caster != null then
        PauseUnit(caster, false)
    endif
    if GetUnitState(caster, UNIT_STATE_LIFE) > .405 then
        SetUnitAnimation(caster, "stand")
    else
        SetUnitAnimation(caster, "death")
    endif
    UnitRemoveAbility(caster, 'A0HD')
    SetArmorAbilityLevel(caster, 30)
    SetAttackSpeedAbilityLevel(caster, addas)
    UnitApplyTimedLife(dammi, 'BTLF', 1.)
    UnitAddAbility(dammi, 'A0HE')
    IssueTargetOrderById(dammi, $D0085, caster)
    if IsPlayerInForce(GetOwningPlayer(caster), udg_Players_Enemy_Group) then
        IssuePointOrderById(caster, $D000F, GetRectCenterX(gg_rct_cast_magi), GetRectCenterY(gg_rct_cast_magi))
    endif
    TimerStart(t, wait, false, function Trig_Victim_Search_Stand2_Actions)
endfunction

function Trig_Victim_Search_Actions
    unit caster = GetSpellAbilityUnit()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer addas = 80
    real wait = 2.4
    PauseUnit(caster, true)
    SetUnitAnimation(caster, "stand")
    SetUnitAnimationByIndex(caster, 1)
    UnitAddAbility(caster, 'A0HD')
    SetArmorAbilityLevel(caster, -30)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveInteger(udg_hash, h, 2, addas)
    TimerStart(t, wait, false, function Trig_Victim_Search_Stand_Actions)
endfunction

function Trig_Victim_Search_Conditions returns boolean
    return GetSpellAbilityId() == 'A0HC'
endfunction

function InitTrig_Victim_Search
    integer index = 0
    gg_trg_Victim_Search = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Victim_Search, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Victim_Search, Condition(function Trig_Victim_Search_Conditions))
    TriggerAddAction(gg_trg_Victim_Search, function Trig_Victim_Search_Actions)
endfunction
