trigger gg_trg_Remove_Dammi_Items = null

function Trig_Remove_Dammi_Items_Conditions returns boolean
    return GetItemTypeId(GetManipulatedItem()) == 'I035'
endfunction

function Trig_Remove_Dammi_Items_Actions
    RemoveItem(GetManipulatedItem())
    SimError(GetOwningPlayer(GetTriggerUnit()), "Для покупки это предмета не нужен рецепт!")
endfunction

function InitTrig_Remove_Dammi_Items
    gg_trg_Remove_Dammi_Items = CreateTrigger()
    DisableTrigger(gg_trg_Remove_Dammi_Items)
    TriggerRegisterAnyUnitEventBJ(gg_trg_Remove_Dammi_Items, EVENT_PLAYER_UNIT_PICKUP_ITEM)
    TriggerAddCondition(gg_trg_Remove_Dammi_Items, Condition(function Trig_Remove_Dammi_Items_Conditions))
    TriggerAddAction(gg_trg_Remove_Dammi_Items, function Trig_Remove_Dammi_Items_Actions)
endfunction
