trigger gg_trg_ChargesConnecting = null

function Trig_ChargesConnecting_Conditions returns boolean
    return GetItemCharges(GetManipulatedItem()) > 0 and GetItemTypeId(GetManipulatedItem()) != 'I055' and GetItemTypeId(GetManipulatedItem()) != 'I056' and GetItemTypeId(GetManipulatedItem()) != 'I057' and GetItemTypeId(GetManipulatedItem()) != 'I058'
endfunction

function Trig_ChargesConnecting_Actions
    UnitRemoveItemSwapped(GetManipulatedItem(), GetManipulatingUnit())
    if UnitHasItemOfTypeBJ(GetManipulatingUnit(), GetItemTypeId(GetManipulatedItem())) == false then
        CreateItemLoc(GetItemTypeId(GetManipulatedItem()), GetUnitLoc(GetManipulatingUnit()))
        DisableTrigger(GetTriggeringTrigger())
        UnitAddItem(GetManipulatingUnit(), bj_lastCreatedItem)
        EnableTrigger(GetTriggeringTrigger())
        SetItemCharges(bj_lastCreatedItem, GetItemCharges(GetManipulatedItem()))
    else
        SetItemCharges(GetItemOfTypeFromUnitBJ(GetManipulatingUnit(), GetItemTypeId(GetManipulatedItem())), GetItemCharges(GetItemOfTypeFromUnitBJ(GetManipulatingUnit(), GetItemTypeId(GetManipulatedItem()))) + GetItemCharges(GetManipulatedItem()))
    endif
    RemoveItem(GetManipulatedItem())
endfunction

function InitTrig_ChargesConnecting
    gg_trg_ChargesConnecting = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_ChargesConnecting, EVENT_PLAYER_UNIT_PICKUP_ITEM)
    TriggerAddCondition(gg_trg_ChargesConnecting, Condition(function Trig_ChargesConnecting_Conditions))
    TriggerAddAction(gg_trg_ChargesConnecting, function Trig_ChargesConnecting_Actions)
endfunction
