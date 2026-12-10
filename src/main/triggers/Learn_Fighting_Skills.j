trigger gg_trg_Learn_Fighting_Skills = null

function Trig_Learn_Fighting_Skills_Actions
    unit u = GetLearningUnit()
    integer h = GetHandleId(u)
    integer lvl = GetUnitAbilityLevel(u, 'A0EU')
    if lvl == 1 then
        SaveInteger(udg_hash, h, 2, $A)
        SetAttackAbilityLevel(u, $A)
        SetArmorAbilityLevel(u, 2)
        if LoadBoolean(udg_hash, h, 1) == false then
            SetAttackSpeedAbilityLevel(u, $A)
        endif
    else
        SetAttackAbilityLevel(u, 5)
        SetArmorAbilityLevel(u, 1)
        if LoadBoolean(udg_hash, h, 1) == false then
            SetAttackSpeedAbilityLevel(u, 5)
        endif
    endif
endfunction

function Trig_Learn_Fighting_Skills_Conditions returns boolean
    return GetLearnedSkill() == 'A0EU' and GetUnitTypeId(GetLearningUnit()) != 'h00U'
endfunction

function InitTrig_Learn_Fighting_Skills
    integer index = 0
    gg_trg_Learn_Fighting_Skills = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Learn_Fighting_Skills, Player(index), EVENT_PLAYER_HERO_SKILL, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Learn_Fighting_Skills, Condition(function Trig_Learn_Fighting_Skills_Conditions))
    TriggerAddAction(gg_trg_Learn_Fighting_Skills, function Trig_Learn_Fighting_Skills_Actions)
endfunction
