trigger gg_trg_Show_Ability_Learn = null

function Trig_Show_Ability_Learn_Actions
    unit hero = GetLearningUnit()
    player p = GetOwningPlayer(hero)
    integer id = GetLearnedSkill()
    if IsPlayerInForce(GetLocalPlayer(), bj_FORCE_ALL_PLAYERS) and udg_System_ShowAbil_And_Items_Hint[GetPlayerId(GetLocalPlayer()) + 1] then
        DisplayTextToPlayer(GetLocalPlayer(), .0, .0, udg_ColorString[GetPlayerId(p) + 1] + GetPlayerName(p) + "|r изучил способность |cff99ccff" + GetObjectName(id) + "|r ( |cFF969696" + I2S(GetUnitAbilityLevel(hero, id) - 1) + "|r»»|cff99ccff" + I2S(GetUnitAbilityLevel(hero, id)) + "|r )")
    endif
endfunction

function Trig_Show_Ability_Learn_Conditions returns boolean
    return (IsUnitType(GetLearningUnit(), UNIT_TYPE_HERO) and GetPlayerId(GetOwningPlayer(GetLearningUnit())) <= 8) != null
endfunction

function InitTrig_Show_Ability_Learn
    integer index = 0
    gg_trg_Show_Ability_Learn = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Show_Ability_Learn, Player(index), EVENT_PLAYER_HERO_SKILL, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Show_Ability_Learn, Condition(function Trig_Show_Ability_Learn_Conditions))
    TriggerAddAction(gg_trg_Show_Ability_Learn, function Trig_Show_Ability_Learn_Actions)
endfunction
