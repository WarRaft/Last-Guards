trigger gg_trg_System_Personal_Items_Pick_Up_Item = null

function Trig_System_Personal_Items_Pick_Up_Item_Actions
    item it = GetManipulatedItem()
    integer cv = GetItemUserData(it)
    real x = GetUnitX(GetManipulatingUnit())
    real y = GetUnitY(GetManipulatingUnit())
    if GetItemType(it) != ITEM_TYPE_CHARGED and GetItemType(it) != ITEM_TYPE_POWERUP then
        if not (cv == 0 or cv == GetPlayerId(GetOwningPlayer(GetManipulatingUnit())) + 1) then
            SetItemPosition(it, x, y)
            SimError(GetOwningPlayer(GetManipulatingUnit()), "Вы не можете подбирать чужие предметы")
        endif
    endif
endfunction

function InitTrig_System_Personal_Items_Pick_Up_Item
    integer index = 0
    gg_trg_System_Personal_Items_Pick_Up_Item = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_System_Personal_Items_Pick_Up_Item, Player(index), EVENT_PLAYER_UNIT_PICKUP_ITEM, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddAction(gg_trg_System_Personal_Items_Pick_Up_Item, function Trig_System_Personal_Items_Pick_Up_Item_Actions)
endfunction
