trigger gg_trg_Troll_Dead_Remove_Bugs = null

function Trig_Troll_Dead_Remove_Bugs_Actions
    integer h = GetHandleId(GetDyingUnit())
    effect ef = LoadEffectHandle(udg_hash, h, 55)
    DestroyEffect(ef)
    ef = LoadEffectHandle(udg_hash, h, 56)
    DestroyEffect(ef)
    ef = LoadEffectHandle(udg_hash, h, 57)
    DestroyEffect(ef)
endfunction

function Trig_Troll_Dead_Remove_Bugs_Conditions returns boolean
    return GetUnitAbilityLevel(GetDyingUnit(), 'A09E') > 0
endfunction

function InitTrig_Troll_Dead_Remove_Bugs
    integer index = 0
    gg_trg_Troll_Dead_Remove_Bugs = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Troll_Dead_Remove_Bugs, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Troll_Dead_Remove_Bugs, Condition(function Trig_Troll_Dead_Remove_Bugs_Conditions))
    TriggerAddAction(gg_trg_Troll_Dead_Remove_Bugs, function Trig_Troll_Dead_Remove_Bugs_Actions)
endfunction
