trigger gg_trg_upgrade_Berserk = null

function Trig_upgrade_Berserk_Conditions returns boolean
    return GetLearnedSkill() == 'A0AZ'
endfunction

function Trig_upgrade_Berserk_Actions
    SetPlayerTechResearched(GetOwningPlayer(GetTriggerUnit()), 'R007', GetLearnedSkillLevel())
endfunction

function InitTrig_upgrade_Berserk
    integer index = 0
    gg_trg_upgrade_Berserk = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_upgrade_Berserk, Player(index), EVENT_PLAYER_HERO_SKILL, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_upgrade_Berserk, Condition(function Trig_upgrade_Berserk_Conditions))
    TriggerAddAction(gg_trg_upgrade_Berserk, function Trig_upgrade_Berserk_Actions)
endfunction
