trigger gg_trg_Learn_Stone_Armor = null

function Trig_Learn_Stone_Armor_Actions
    unit u = GetLearningUnit()
    if GetUnitAbilityLevel(u, 'A0MK') == 1 then
        SetArmorAbilityLevel(u, 3)
    else
        SetArmorAbilityLevel(u, 2)
    endif
endfunction

function Trig_Learn_Stone_Armor_Conditions returns boolean
    return GetLearnedSkill() == 'A0MK' and GetUnitTypeId(GetLearningUnit()) != 'h00U'
endfunction

function InitTrig_Learn_Stone_Armor
    integer index = 0
    gg_trg_Learn_Stone_Armor = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Learn_Stone_Armor, Player(index), EVENT_PLAYER_HERO_SKILL, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Learn_Stone_Armor, Condition(function Trig_Learn_Stone_Armor_Conditions))
    TriggerAddAction(gg_trg_Learn_Stone_Armor, function Trig_Learn_Stone_Armor_Actions)
endfunction
