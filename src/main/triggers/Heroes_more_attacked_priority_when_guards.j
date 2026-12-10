trigger gg_trg_Heroes_more_attacked_priority_when_guards = null

function IsUnitInvulnerable takes unit Unit returns boolean
    real Health_Current = GetWidgetLife(Unit)
    real Mana_Current = GetUnitState(Unit, UNIT_STATE_MANA)
    boolean Check_Health
    SetWidgetLife(Unit, Health_Current + .001)
    if Health_Current != GetWidgetLife(Unit) then
        UnitDamageTarget(Unit, Unit, .001, false, true, null, null, null)
        Check_Health = GetWidgetLife(Unit) == Health_Current + .001
    else
        UnitDamageTarget(Unit, Unit, .001, false, true, null, null, null)
        Check_Health = GetWidgetLife(Unit) == Health_Current
        SetWidgetLife(Unit, Health_Current)
    endif
    if Check_Health then
        return not (GetUnitState(Unit, UNIT_STATE_MANA) != Mana_Current)
    endif
    return Check_Health
endfunction

function Trig_Heroes_more_attacked_priority_when_guards_Group_Filter returns boolean
    return GetUnitState(GetFilterUnit(), UNIT_STATE_LIFE) >= .45 and IsUnitInvulnerable(GetFilterUnit()) == false and GetPlayerId(GetOwningPlayer(GetFilterUnit())) <= 8 and IsPlayerEnemy(GetOwningPlayer(GetAttacker()), GetOwningPlayer(GetFilterUnit()))
endfunction

function Trig_Heroes_more_attacked_priority_when_guards_Actions
    group g = CreateGroup()
    unit attacked = GetTriggerUnit()
    unit attacker = GetAttacker()
    unit ally
    GroupEnumUnitsInRange(g, GetUnitX(attacked), GetUnitY(attacked), 500., Filter(function Trig_Heroes_more_attacked_priority_when_guards_Group_Filter))
    if CountUnitsInGroup(g) > 1 then
        FilterMostNearUnit(g, attacked)
        ally = udg_Unit_FilterMostNearUnit
    endif
    if ally != null then
        IssueTargetOrderById(attacker, $D000F, ally)
    endif
endfunction

function Trig_Heroes_more_attacked_priority_when_guards_Conditions returns boolean
    return GetUnitState(GetTriggerUnit(), UNIT_STATE_LIFE) >= .405 and IsUnitIllusion(GetTriggerUnit()) == false and GetPlayerId(GetOwningPlayer(GetAttacker())) >= 9 and GetUnitTypeId(GetTriggerUnit()) == 'e002' or GetUnitTypeId(GetTriggerUnit()) == 'h01K' or GetUnitTypeId(GetTriggerUnit()) == 'n00Y' or GetUnitTypeId(GetTriggerUnit()) == 'o003'
endfunction

function InitTrig_Heroes_more_attacked_priority_when_guards
    integer index = 0
    gg_trg_Heroes_more_attacked_priority_when_guards = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Heroes_more_attacked_priority_when_guards, Player(index), EVENT_PLAYER_UNIT_ATTACKED, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Heroes_more_attacked_priority_when_guards, Condition(function Trig_Heroes_more_attacked_priority_when_guards_Conditions))
    TriggerAddAction(gg_trg_Heroes_more_attacked_priority_when_guards, function Trig_Heroes_more_attacked_priority_when_guards_Actions)
endfunction
