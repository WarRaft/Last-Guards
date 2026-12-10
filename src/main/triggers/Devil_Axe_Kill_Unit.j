trigger gg_trg_Devil_Axe_Kill_Unit = null

function Trig_Devil_Axe_Kill_Unit_Actions
    SetHeroStr(GetKillingUnit(), GetHeroStr(GetKillingUnit(), false) + 3, true)
    SetUnitState(GetKillingUnit(), UNIT_STATE_LIFE, GetUnitState(GetKillingUnit(), UNIT_STATE_LIFE) + GetUnitState(GetDyingUnit(), UNIT_STATE_MAX_LIFE) * .15)
    DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodPeasant.mdl", GetUnitX(GetDyingUnit()), GetUnitY(GetDyingUnit())))
    DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodSorceress.mdl", GetUnitX(GetDyingUnit()), GetUnitY(GetDyingUnit())))
    DestroyEffectWithWait(AddSpecialEffectTarget("Effects\\BloodBreathDamage.mdx", GetKillingUnit(), "origin"), 2.)
    SaveInteger(udg_hash, GetHandleId(GetKillingUnit()), 'd', LoadInteger(udg_hash, GetHandleId(GetKillingUnit()), 'd') + 3)
endfunction

function Trig_Devil_Axe_Kill_Unit_Conditions returns boolean
    return LoadBoolean(udg_hash, GetHandleId(GetKillingUnit()), 99)
endfunction

function InitTrig_Devil_Axe_Kill_Unit
    integer index = 0
    gg_trg_Devil_Axe_Kill_Unit = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Devil_Axe_Kill_Unit, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Devil_Axe_Kill_Unit, Condition(function Trig_Devil_Axe_Kill_Unit_Conditions))
    TriggerAddAction(gg_trg_Devil_Axe_Kill_Unit, function Trig_Devil_Axe_Kill_Unit_Actions)
endfunction
