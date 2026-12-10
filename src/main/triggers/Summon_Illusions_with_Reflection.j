trigger gg_trg_Summon_Illusions_with_Reflection = null

function Trig_Summon_Illusions_with_Reflection_Actions
    unit illusion = GetSummonedUnit()
    unit dammi = GetSummoningUnit()
    unit target
    integer idhero = GetHandleId(udg_herounit[GetPlayerId(GetOwningPlayer(illusion)) + 1])
    if LoadBoolean(udg_hash, GetHandleId(dammi), 3) then
        target = LoadUnitHandle(udg_hash, GetHandleId(dammi), 2)
        if target != null then
            SetUnitPosition(illusion, GetUnitX(target), GetUnitY(target))
            SetUnitPosition(illusion, GetUnitX(target) + 75. * Cos(GetRandomReal(.0, 360.) * bj_DEGTORAD), GetUnitY(target) + 75. * Sin(GetRandomReal(.0, 360.) * bj_DEGTORAD))
            UnitApplyTimedLife(illusion, 'BTLF', 5.)
            UnitAddAbility(illusion, 'Aloc')
            UnitRemoveAbility(illusion, 'A0F3')
            SetUnitVertexColor(illusion, $96, $96, $96, 'd')
            IssueTargetOrderById(illusion, $D000F, target)
        else
            RemoveUnit(illusion)
        endif
    else
        if LoadBoolean(udg_hash, GetHandleId(dammi), 5) then
            target = LoadUnitHandle(udg_hash, GetHandleId(dammi), 4)
            SetUnitPosition(illusion, GetUnitX(target) + 50. * Cos(LoadReal(udg_hash, GetHandleId(dammi), 6) * bj_DEGTORAD), GetUnitY(target) + 50. * Sin(LoadReal(udg_hash, GetHandleId(dammi), 6) * bj_DEGTORAD))
            IssueTargetOrderById(illusion, $D000F, target)
        else
            SaveInteger(udg_hash, idhero, 60, LoadInteger(udg_hash, idhero, 60) + 1)
            SaveInteger(udg_hash, GetHandleId(illusion), 1, $A)
        endif
    endif
endfunction

function Trig_Summon_Illusions_with_Reflection_Conditions returns boolean
    return GetUnitTypeId(GetSummonedUnit()) == 'E004' and GetUnitAbilityLevel(GetSummoningUnit(), 'A0AY') > 0
endfunction

function InitTrig_Summon_Illusions_with_Reflection
    integer index = 0
    gg_trg_Summon_Illusions_with_Reflection = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Summon_Illusions_with_Reflection, Player(index), EVENT_PLAYER_UNIT_SUMMON, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Summon_Illusions_with_Reflection, Condition(function Trig_Summon_Illusions_with_Reflection_Conditions))
    TriggerAddAction(gg_trg_Summon_Illusions_with_Reflection, function Trig_Summon_Illusions_with_Reflection_Actions)
endfunction
