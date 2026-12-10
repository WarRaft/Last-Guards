trigger gg_trg_attack_hero_Rage = null

function Trig_attack_hero_Rage_Conditions returns boolean
    return IsUnitEnemy(GetAttacker(), GetOwningPlayer(GetTriggerUnit())) and GetUnitAbilityLevel(GetTriggerUnit(), 'A0B2') >= 1
endfunction

function Trig_attack_hero_Rage_Actions
    if GetRandomInt(1, 2) == 1 then
        if udg_DrenorBugaiRage <= '}' * GetUnitAbilityLevel(GetTriggerUnit(), 'A0B2') + 75 * GetUnitAbilityLevel(GetTriggerUnit(), 'A0AZ') - 1 then
            udg_DrenorBugaiRage = udg_DrenorBugaiRage + 1
            if udg_DrenorBugaiRage / 5 * 5 >= udg_DrenorBugaiRage then
                SetAttackSpeedAbilityLevel(udg_GrorTar, 1)
            endif
        else
            udg_DrenorBugaiRage = '}' * GetUnitAbilityLevel(GetTriggerUnit(), 'A0B2') + 75 * GetUnitAbilityLevel(GetTriggerUnit(), 'A0AZ')
        endif
    endif
    DisableTrigger(gg_trg_Sniatie_Rage)
    TimerStart(udg_GrogTarRageTimer, 4., false, null)
endfunction

function InitTrig_attack_hero_Rage
    integer index = 0
    gg_trg_attack_hero_Rage = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_attack_hero_Rage, Player(index), EVENT_PLAYER_UNIT_ATTACKED, null)
        index = index + 1
        exitwhen index == 16
    endloop
    DisableTrigger(gg_trg_attack_hero_Rage)
    TriggerAddCondition(gg_trg_attack_hero_Rage, Condition(function Trig_attack_hero_Rage_Conditions))
    TriggerAddAction(gg_trg_attack_hero_Rage, function Trig_attack_hero_Rage_Actions)
endfunction
