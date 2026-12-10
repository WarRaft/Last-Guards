integer array udg_Count_Item_Tips_Message
trigger gg_trg_System_Personal_Items_Buy_Item = null

function Trig_System_Personal_Items_Buy_Item_Actions
    item it = GetSoldItem()
    string name = GetItemName(it)
    player p
    if GetItemType(GetSoldItem()) == ITEM_TYPE_UNKNOWN then
        p = GetOwningPlayer(GetBuyingUnit())
        SetItemUserData(it, GetPlayerId(GetOwningPlayer(GetBuyingUnit())) + 1)
        if IsPlayerInForce(GetLocalPlayer(), bj_FORCE_ALL_PLAYERS) and udg_System_ShowAbil_And_Items_Hint[GetPlayerId(GetLocalPlayer()) + 1] and GetItemType(GetSoldItem()) == ITEM_TYPE_PERMANENT then
            DisplayTextToPlayer(GetLocalPlayer(), .0, .0, udg_ColorString[GetPlayerId(p) + 1] + GetPlayerName(p) + "|r приобрел предмет |cff99ccff" + name + "|r")
        endif
        if IsPlayerInForce(GetLocalPlayer(), bj_FORCE_ALL_PLAYERS) and GetLocalPlayer() == p and udg_Count_Item_Tips_Message[GetPlayerId(p) + 1] <= 2 then
            DisplayTextToPlayer(GetLocalPlayer(), .0, .0, "|cff99ccffВНИМАНИЕ|r: ЛЮБОЙ предмет (даже сборный) вы можете купить |cFFFF0000Одним Нажатием|r (при достаточном количестве золота и места).")
            udg_Count_Item_Tips_Message[GetPlayerId(p) + 1] = udg_Count_Item_Tips_Message[GetPlayerId(p) + 1] + 1
        endif
    endif
endfunction

function InitTrig_System_Personal_Items_Buy_Item
    integer index = 0
    gg_trg_System_Personal_Items_Buy_Item = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_System_Personal_Items_Buy_Item, Player(index), EVENT_PLAYER_UNIT_SELL_ITEM, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddAction(gg_trg_System_Personal_Items_Buy_Item, function Trig_System_Personal_Items_Buy_Item_Actions)
endfunction
