trigger gg_trg_Blood_Bow = null

function Trig_Blood_Bow_Remove_Effects_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    integer attackspeed = LoadInteger(udg_hash, h, 1)
    unit damager = LoadUnitHandle(udg_hash, h, 2)
    effect ef = LoadEffectHandle(udg_hash, h, 3)
    DestroyEffect(ef)
    ef = LoadEffectHandle(udg_hash, h, 4)
    DestroyEffect(ef)
    SetAttackSpeedAbilityLevel(damager, -attackspeed)
    SetAttackAbilityLevel(damager, -R2I(attackspeed / 2))
    SaveInteger(udg_hash, GetHandleId(damager), $82, 0)
    SaveTimerHandle(udg_hash, GetHandleId(damager), $81, null)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Blood_Bow_Actions
    unit killer = GetKillingUnit()
    SetUnitState(killer, UNIT_STATE_LIFE, GetUnitState(killer, UNIT_STATE_LIFE) + GetUnitState(GetDyingUnit(), UNIT_STATE_MAX_LIFE) * .1)
    DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodPriest.mdl", killer, "chest"))
endfunction

function Trig_Blood_Bow_Conditions returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), 'A0O0') >= 1
endfunction

function InitTrig_Blood_Bow
    integer index = 0
    gg_trg_Blood_Bow = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Blood_Bow, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Blood_Bow, Condition(function Trig_Blood_Bow_Conditions))
    TriggerAddAction(gg_trg_Blood_Bow, function Trig_Blood_Bow_Actions)
endfunction
