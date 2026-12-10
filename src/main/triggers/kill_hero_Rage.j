trigger gg_trg_kill_hero_Rage = null

function Trig_kill_hero_Rage_Conditions returns boolean
    return GetUnitAbilityLevel(GetKillingUnit(), 'A0B2') >= 1
endfunction

function Trig_kill_hero_Rage_Actions
    if udg_DrenorBugaiRage <= '}' * GetUnitAbilityLevel(GetKillingUnit(), 'A0B2') + 75 * GetUnitAbilityLevel(GetKillingUnit(), 'A0AZ') - 5 then
        udg_DrenorBugaiRage = udg_DrenorBugaiRage + 5
        SetAttackSpeedAbilityLevel(udg_GrorTar, 1)
        if IsUnitType(GetDyingUnit(), UNIT_TYPE_ANCIENT) or IsUnitType(GetDyingUnit(), UNIT_TYPE_HERO) and udg_DrenorBugaiRage <= '}' * GetUnitAbilityLevel(GetKillingUnit(), 'A0B2') + 75 * GetUnitAbilityLevel(GetKillingUnit(), 'A0AZ') - 85 then
            udg_DrenorBugaiRage = udg_DrenorBugaiRage + 85
            SetAttackSpeedAbilityLevel(udg_GrorTar, 9)
        endif
    endif
    DisableTrigger(gg_trg_Sniatie_Rage)
    TimerStart(udg_GrogTarRageTimer, 4., false, null)
endfunction

function InitTrig_kill_hero_Rage
    integer index = 0
    gg_trg_kill_hero_Rage = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_kill_hero_Rage, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    DisableTrigger(gg_trg_kill_hero_Rage)
    TriggerAddCondition(gg_trg_kill_hero_Rage, Condition(function Trig_kill_hero_Rage_Conditions))
    TriggerAddAction(gg_trg_kill_hero_Rage, function Trig_kill_hero_Rage_Actions)
endfunction
