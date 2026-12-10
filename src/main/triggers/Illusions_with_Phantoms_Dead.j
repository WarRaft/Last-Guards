trigger gg_trg_Illusions_with_Phantoms_Dead = null

function Trig_Illusions_with_Phantoms_Dead_Actions
    integer idhero = GetHandleId(udg_herounit[GetPlayerId(GetOwningPlayer(GetDyingUnit())) + 1])
    integer count = LoadInteger(udg_hash, idhero, 60)
    if count > 0 then
        SaveInteger(udg_hash, idhero, 60, count - 1)
    endif
endfunction

function Trig_Illusions_with_Phantoms_Dead_Conditions returns boolean
    return GetUnitTypeId(GetDyingUnit()) == 'E004' and IsUnitIllusion(GetDyingUnit()) and HaveSavedInteger(udg_hash, GetHandleId(GetDyingUnit()), 1)
endfunction

function InitTrig_Illusions_with_Phantoms_Dead
    integer index = 0
    gg_trg_Illusions_with_Phantoms_Dead = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Illusions_with_Phantoms_Dead, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Illusions_with_Phantoms_Dead, Condition(function Trig_Illusions_with_Phantoms_Dead_Conditions))
    TriggerAddAction(gg_trg_Illusions_with_Phantoms_Dead, function Trig_Illusions_with_Phantoms_Dead_Actions)
endfunction
