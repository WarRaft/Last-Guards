trigger gg_trg_Demon_Axe_Kill_Unit = null

function Trig_Demon_Axe_Kill_Unit_Actions
    unit killer = GetKillingUnit()
    SetUnitAbilityLevel(killer, 'A0J2', GetUnitAbilityLevel(killer, 'A0J2') + 1)
endfunction

function Trig_Demon_Axe_Kill_Unit_Conditions returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), 'A0J2') > 0
endfunction

function InitTrig_Demon_Axe_Kill_Unit
    integer index = 0
    gg_trg_Demon_Axe_Kill_Unit = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Demon_Axe_Kill_Unit, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Demon_Axe_Kill_Unit, Condition(function Trig_Demon_Axe_Kill_Unit_Conditions))
    TriggerAddAction(gg_trg_Demon_Axe_Kill_Unit, function Trig_Demon_Axe_Kill_Unit_Actions)
endfunction
