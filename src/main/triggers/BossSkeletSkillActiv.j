trigger gg_trg_BossSkeletSkillActiv = null

function Trig_BossSkeletSkillActiv_Conditions returns boolean
    return GetUnitTypeId(GetTriggerUnit()) == 'n00K'
endfunction

function Trig_BossSkeletSkillActiv_Actions
    IssueTargetOrderById(GetTriggerUnit(), $D007F, GetAttacker())
endfunction

function InitTrig_BossSkeletSkillActiv
    integer index = 0
    gg_trg_BossSkeletSkillActiv = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_BossSkeletSkillActiv, Player(index), EVENT_PLAYER_UNIT_ATTACKED, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_BossSkeletSkillActiv, Condition(function Trig_BossSkeletSkillActiv_Conditions))
    TriggerAddAction(gg_trg_BossSkeletSkillActiv, function Trig_BossSkeletSkillActiv_Actions)
endfunction
