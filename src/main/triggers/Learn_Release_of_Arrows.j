trigger gg_trg_Learn_Release_of_Arrows = null

function Trig_Learn_Release_of_Arrows_Actions
    unit u = GetLearningUnit()
    integer lvl = GetUnitAbilityLevel(u, 'A0EH')
    if lvl == 1 then
        UnitAddAbility(u, 'A0EK')
        UnitAddAbility(u, 'A0EL')
        UnitAddAbility(u, 'A0EG')
        UnitMakeAbilityPermanent(u, true, 'A0EK')
        UnitMakeAbilityPermanent(u, true, 'A0EL')
        UnitMakeAbilityPermanent(u, true, 'A0EG')
    else
        SetUnitAbilityLevel(u, 'A0EK', lvl)
        SetUnitAbilityLevel(u, 'A0EL', lvl)
        SetUnitAbilityLevel(u, 'A0EG', lvl)
    endif
endfunction

function Trig_Learn_Release_of_Arrows_Conditions returns boolean
    return GetLearnedSkill() == 'A0EH' and GetUnitTypeId(GetLearningUnit()) != 'h00U'
endfunction

function InitTrig_Learn_Release_of_Arrows
    integer index = 0
    gg_trg_Learn_Release_of_Arrows = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Learn_Release_of_Arrows, Player(index), EVENT_PLAYER_HERO_SKILL, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Learn_Release_of_Arrows, Condition(function Trig_Learn_Release_of_Arrows_Conditions))
    TriggerAddAction(gg_trg_Learn_Release_of_Arrows, function Trig_Learn_Release_of_Arrows_Actions)
endfunction
