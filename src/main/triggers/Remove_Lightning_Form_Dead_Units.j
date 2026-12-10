trigger gg_trg_Remove_Lightning_Form_Dead_Units = null

function Trig_Remove_Lightning_Form_Dead_Units_Actions
    DestroyLightning(LoadLightningHandle(udg_hash, GetHandleId(GetDyingUnit()), $A3))
    SaveLightningHandle(udg_hash, GetHandleId(GetDyingUnit()), $A3, null)
endfunction

function Trig_Remove_Lightning_Form_Dead_Units_Conditions returns boolean
    return LoadLightningHandle(udg_hash, GetHandleId(GetDyingUnit()), $A3) != null
endfunction

function InitTrig_Remove_Lightning_Form_Dead_Units
    integer index = 0
    gg_trg_Remove_Lightning_Form_Dead_Units = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Remove_Lightning_Form_Dead_Units, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Remove_Lightning_Form_Dead_Units, Condition(function Trig_Remove_Lightning_Form_Dead_Units_Conditions))
    TriggerAddAction(gg_trg_Remove_Lightning_Form_Dead_Units, function Trig_Remove_Lightning_Form_Dead_Units_Actions)
endfunction
