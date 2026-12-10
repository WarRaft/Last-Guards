trigger gg_trg_Blood_Dagger = null

function Trig_Blood_Dagger_Actions
    unit killer = GetKillingUnit()
    SetUnitState(killer, UNIT_STATE_LIFE, GetUnitState(killer, UNIT_STATE_LIFE) + GetUnitState(GetDyingUnit(), UNIT_STATE_MAX_LIFE) * .1)
    DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodPriest.mdl", killer, "chest"))
endfunction

function Trig_Blood_Dagger_Conditions returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), 'A0IG') >= 1
endfunction

function InitTrig_Blood_Dagger
    integer index = 0
    gg_trg_Blood_Dagger = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Blood_Dagger, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Blood_Dagger, Condition(function Trig_Blood_Dagger_Conditions))
    TriggerAddAction(gg_trg_Blood_Dagger, function Trig_Blood_Dagger_Actions)
endfunction
