trigger gg_trg_Remove_Effects_From_Bosses = null

function Trig_Remove_Effects_From_Bosses_Actions
    integer h = GetHandleId(GetDyingUnit())
    if LoadEffectHandle(udg_hash, h, $A8) != null then
        DestroyEffect(LoadEffectHandle(udg_hash, h, $A8))
    endif
    if LoadEffectHandle(udg_hash, h, $A9) != null then
        DestroyEffect(LoadEffectHandle(udg_hash, h, $A9))
    endif
endfunction

function Trig_Remove_Effects_From_Bosses_Conditions returns boolean
    return GetUnitAbilityLevel(GetDyingUnit(), 'A09L') > 0
endfunction

function InitTrig_Remove_Effects_From_Bosses
    integer index = 0
    gg_trg_Remove_Effects_From_Bosses = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Remove_Effects_From_Bosses, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Remove_Effects_From_Bosses, Condition(function Trig_Remove_Effects_From_Bosses_Conditions))
    TriggerAddAction(gg_trg_Remove_Effects_From_Bosses, function Trig_Remove_Effects_From_Bosses_Actions)
endfunction
