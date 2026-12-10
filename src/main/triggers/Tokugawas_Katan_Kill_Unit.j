trigger gg_trg_Tokugawas_Katan_Kill_Unit = null

function Trig_Tokugawas_Katan_Kill_Unit_Actions
    SetHeroAgi(GetKillingUnit(), GetHeroAgi(GetKillingUnit(), false) + 1, true)
endfunction

function Trig_Tokugawas_Katan_Kill_Unit_Conditions returns boolean
    return LoadBoolean(udg_hash, GetHandleId(GetKillingUnit()), 98) and GetRandomInt(1, 'd') <= 20
endfunction

function InitTrig_Tokugawas_Katan_Kill_Unit
    integer index = 0
    gg_trg_Tokugawas_Katan_Kill_Unit = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Tokugawas_Katan_Kill_Unit, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Tokugawas_Katan_Kill_Unit, Condition(function Trig_Tokugawas_Katan_Kill_Unit_Conditions))
    TriggerAddAction(gg_trg_Tokugawas_Katan_Kill_Unit, function Trig_Tokugawas_Katan_Kill_Unit_Actions)
endfunction
