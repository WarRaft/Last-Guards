trigger gg_trg_Learn_Power_of_Ancestors = null

function Trig_Learn_Power_of_Ancestors_Actions
    unit u = GetLearningUnit()
    integer lvl = GetUnitAbilityLevel(u, 'A0OP')
    if lvl == 1 then
        UnitAddAbility(u, 'A0OS')
        UnitAddAbility(u, 'A0OR')
        UnitMakeAbilityPermanent(u, true, 'A0OS')
        UnitMakeAbilityPermanent(u, true, 'A0OR')
    else
        SetUnitAbilityLevel(u, 'A0OS', lvl)
        SetUnitAbilityLevel(u, 'A0OR', lvl)
        SetUnitAbilityLevel(u, 'A0OT', lvl)
        SetUnitAbilityLevel(u, 'A0OO', lvl)
    endif
endfunction

function Trig_Learn_Power_of_Ancestors_Conditions returns boolean
    return GetLearnedSkill() == 'A0OP' and GetUnitTypeId(GetLearningUnit()) != 'h00U'
endfunction

function InitTrig_Learn_Power_of_Ancestors
    integer index = 0
    gg_trg_Learn_Power_of_Ancestors = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Learn_Power_of_Ancestors, Player(index), EVENT_PLAYER_HERO_SKILL, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Learn_Power_of_Ancestors, Condition(function Trig_Learn_Power_of_Ancestors_Conditions))
    TriggerAddAction(gg_trg_Learn_Power_of_Ancestors, function Trig_Learn_Power_of_Ancestors_Actions)
endfunction
