trigger gg_trg_GrogTarDead = null

function Trig_GrogTarDead_Actions
    SetAttackSpeedAbilityLevel(udg_GrorTar, -udg_DrenorBugaiRage / 5)
    udg_DrenorBugaiRage = 0
    DisableTrigger(gg_trg_Sniatie_Rage)
endfunction

function Trig_GrogTarDead_Conditions returns boolean
    return GetDyingUnit() == udg_GrorTar
endfunction

function InitTrig_GrogTarDead
    integer index = 0
    gg_trg_GrogTarDead = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_GrogTarDead, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_GrogTarDead, Condition(function Trig_GrogTarDead_Conditions))
    TriggerAddAction(gg_trg_GrogTarDead, function Trig_GrogTarDead_Actions)
endfunction
