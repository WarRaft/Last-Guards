integer udg_Integer_Item_Recipe_Level = 0
boolean udg_Show_Item_Link_Text = false
trigger gg_trg_ItemPickedUp = null

function LinkItems takes integer count1, integer id1, integer count2, integer id2, integer count3, integer id3, integer count4, integer id4, integer count5, integer id5, integer id, string sef, boolean remove
    integer array count
    integer array itemid
    item array iteminslot
    unit hero = GetTriggerUnit()
    player p = GetOwningPlayer(hero)
    item manipulateditem = GetManipulatedItem()
    integer lopa = 1
    integer index
    item indexItem
    integer counter = 0
    integer numerator = 0
    boolean bol = true
    item finalitem
    integer charges = 0
    integer buysumm = 0
    integer finalcost
    integer costdifference
    item array fastpurchaseitem
    boolean fullinv = true
    boolean stoppurchase = false
    count[1] = count1
    count[2] = count2
    count[3] = count3
    count[4] = count4
    count[5] = count5
    itemid[1] = id1
    itemid[2] = id2
    itemid[3] = id3
    itemid[4] = id4
    itemid[5] = id5
    loop
        exitwhen lopa > 5
        if count[lopa] > 0 then
            index = 0
            numerator = 0
            loop
                exitwhen index > 5
                indexItem = UnitItemInSlot(hero, index)
                if indexItem != null and GetItemTypeId(indexItem) == itemid[lopa] and count[lopa] > numerator then
                    if GetItemCharges(indexItem) > 0 and GetItemCharges(indexItem) > charges then
                        charges = GetItemCharges(indexItem)
                    endif
                    buysumm = buysumm + LoadInteger(udg_hash, itemid[lopa], 'x')
                    counter = counter + 1
                    numerator = numerator + 1
                    iteminslot[counter] = indexItem
                    if udg_Boolean_Player_Fast_Purchase[GetPlayerId(p) + 1] then
                        fastpurchaseitem[counter] = indexItem
                    endif
                endif
                index = index + 1
            endloop
            if numerator < count[lopa] then
                bol = false
            endif
        endif
        lopa = lopa + 1
    endloop
    if LoadStr(udg_hash, GetUnitTypeId(hero), 91) != "ranged" and GetItemTypeId(manipulateditem) == 'I041' then
        bol = false
        stoppurchase = true
        udg_Show_Item_Link_Text = false
        SimError(p, "Этот предмет предназначен только для героев дальнего боя!!!")
        SetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD) + R2I(GetWidgetLife(manipulateditem)))
    endif
    if LoadStr(udg_hash, GetUnitTypeId(hero), 91) != "melee" and GetItemTypeId(manipulateditem) == 'I01R' or GetItemTypeId(manipulateditem) == 'I02M' then
        bol = false
        stoppurchase = true
        udg_Show_Item_Link_Text = false
        SimError(p, "Этот предмет предназначен только для героев ближнего боя!!!")
        SetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD) + R2I(GetWidgetLife(manipulateditem)))
    else
        if GetItemTypeId(manipulateditem) == 'I01R' or GetItemTypeId(manipulateditem) == 'I02M' then
            if (GetItemTypeId(manipulateditem) == 'I01R' and CountItemOfTypeOnUnit(hero, 'I02E') + CountItemOfTypeOnUnit(hero, 'I02N') >= 1) or (GetItemTypeId(manipulateditem) == 'I02M' and CountItemOfTypeOnUnit(hero, 'I02N') >= 1) then
                bol = false
                stoppurchase = true
                udg_Show_Item_Link_Text = false
                SimError(p, "У вашего героя уже есть Топор Вождя Орков или Крушитель!!!")
                SetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD) + R2I(GetWidgetLife(manipulateditem)))
            endif
        endif
    endif
    if bol then
        loop
            exitwhen counter <= 0
            RemoveItem(iteminslot[counter])
            iteminslot[counter] = null
            counter = counter - 1
        endloop
        finalitem = CreateItem(id, GetUnitX(hero), GetUnitY(hero))
        UnitAddItem(hero, finalitem)
        SetItemUserData(finalitem, GetPlayerId(GetOwningPlayer(hero)) + 1)
        if IsPlayerInForce(GetLocalPlayer(), bj_FORCE_ALL_PLAYERS) and udg_System_ShowAbil_And_Items_Hint[GetPlayerId(GetLocalPlayer()) + 1] then
            DisplayTextToPlayer(GetLocalPlayer(), .0, .0, udg_ColorString[GetPlayerId(p) + 1] + GetPlayerName(p) + "|r приобрел предмет |cff99ccff" + GetItemName(finalitem) + "|r")
        endif
        if id == 'I055' or id == 'I056' or id == 'I057' or id == 'I058' then
            SetItemCharges(finalitem, 1)
        endif
        if charges != 0 then
            SetItemCharges(finalitem, charges)
        endif
        udg_Integer_Item_Recipe_Level = -1
        udg_Show_Item_Link_Text = false
        if sef == "" then
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIam\\AIamTarget.mdl", hero, "origin"))
        else
            DestroyEffect(AddSpecialEffectTarget(sef, hero, "origin"))
        endif
    else
        if udg_Boolean_Player_Fast_Purchase[GetPlayerId(p) + 1] and GetItemType(manipulateditem) == ITEM_TYPE_POWERUP and stoppurchase == false and LoadInteger(udg_hash, id, 'y') <= 0 then
            finalcost = LoadInteger(udg_hash, id, 'x')
            costdifference = GetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD) + R2I(GetWidgetLife(manipulateditem)) - finalcost + buysumm
            if costdifference >= 0 then
                lopa = 0
                loop
                    exitwhen lopa > 5
                    if fastpurchaseitem[lopa] != null then
                        RemoveItem(fastpurchaseitem[lopa])
                    endif
                    fastpurchaseitem[lopa] = null
                    iteminslot[lopa] = null
                    lopa = lopa + 1
                endloop
                lopa = 0
                loop
                    exitwhen lopa > 5
                    if UnitItemInSlot(hero, lopa) == null then
                        fullinv = false
                    endif
                    lopa = lopa + 1
                endloop
                if fullinv == false then
                    finalitem = CreateItem(id, GetUnitX(hero), GetUnitY(hero))
                    UnitAddItem(hero, finalitem)
                    SetItemUserData(finalitem, GetPlayerId(GetOwningPlayer(hero)) + 1)
                    SetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD) + R2I(GetWidgetLife(manipulateditem)) - finalcost + buysumm)
                    if IsPlayerInForce(GetLocalPlayer(), bj_FORCE_ALL_PLAYERS) and udg_System_ShowAbil_And_Items_Hint[GetPlayerId(GetLocalPlayer()) + 1] then
                        DisplayTextToPlayer(GetLocalPlayer(), .0, .0, udg_ColorString[GetPlayerId(p) + 1] + GetPlayerName(p) + "|r приобрел предмет |cff99ccff" + GetItemName(finalitem) + "|r")
                    endif
                    if id == 'I055' or id == 'I056' or id == 'I057' or id == 'I058' then
                        SetItemCharges(finalitem, 1)
                    endif
                    if charges != 0 then
                        SetItemCharges(finalitem, charges)
                    endif
                    udg_Integer_Item_Recipe_Level = -1
                    udg_Show_Item_Link_Text = false
                    if sef == "" then
                        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIam\\AIamTarget.mdl", hero, "origin"))
                    else
                        DestroyEffect(AddSpecialEffectTarget(sef, hero, "origin"))
                    endif
                else
                    SoundForPlayer(p, $C)
                    SimError(p, "Недостаточно места в инвентаре.")
                endif
            else
                SoundForPlayer(p, $D)
                SimError(p, "Недостаточно золота для быстрой покупки!!!")
            endif
        endif
    endif
    if GetItemType(manipulateditem) == ITEM_TYPE_POWERUP then
        if bol == false then
            udg_Integer_Item_Recipe_Level = udg_Integer_Item_Recipe_Level - 1
        endif
        if udg_Integer_Item_Recipe_Level < 0 and udg_Show_Item_Link_Text then
            if udg_Boolean_Player_Fast_Purchase[GetPlayerId(p) + 1] and LoadInteger(udg_hash, id, 0) <= 0 then
                if fullinv == false then
                    SoundForPlayer(p, $D)
                    SimError(p, "Недостаточно золота для быстрой покупки!!!")
                endif
            else
                SimError(p, "Для того, чтобы собрать предмет, требуются все компоненты!!!")
            endif
            SetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD) + R2I(GetWidgetLife(manipulateditem)))
        endif
        if udg_Integer_Item_Recipe_Level < 0 then
            RemoveItem(manipulateditem)
        endif
    endif
endfunction

function Trig_ItemPickedUp_Actions
    item it = GetManipulatedItem()
    integer id = GetItemTypeId(it)
    integer itemlevel
    integer h
    integer lopa
    if GetItemType(it) == ITEM_TYPE_POWERUP and id != 'I03A' and id != 'I03B' and id != 'I013' and id != 'I014' and id != 'I016' and id != 'I017' then
        if id == 'I035' or id == 'I00P' or id == 'I03O' then
            RemoveItem(it)
            SimError(GetOwningPlayer(GetTriggerUnit()), "Для покупки это предмета не нужен рецепт!")
        else
            itemlevel = LoadInteger(udg_hash, id, 0)
            lopa = 0
            udg_Show_Item_Link_Text = true
            udg_Integer_Item_Recipe_Level = itemlevel
            loop
                exitwhen itemlevel < lopa or udg_Integer_Item_Recipe_Level < 0
                h = itemlevel * $C
                LinkItems(LoadInteger(udg_hash, id, h + 1), LoadInteger(udg_hash, id, h + 2), LoadInteger(udg_hash, id, h + 3), LoadInteger(udg_hash, id, h + 4), LoadInteger(udg_hash, id, h + 5), LoadInteger(udg_hash, id, h + 6), LoadInteger(udg_hash, id, h + 7), LoadInteger(udg_hash, id, h + 8), LoadInteger(udg_hash, id, h + 9), LoadInteger(udg_hash, id, h + $A), LoadInteger(udg_hash, id, h + $B), LoadStr(udg_hash, id, h + $C), true)
                itemlevel = itemlevel - 1
            endloop
            itemlevel = 0
            h = 0
        endif
    else
        if id != 'I03A' and id != 'I03B' and id != 'I013' and id != 'I014' and id != 'I016' and id != 'I017' and id != 'I01Y' then
            LinkItems(1, 'I01U', 1, 'I01K', 1, 'I004', 0, 0, 0, 0, 'I01S', "", false)
            LinkItems(2, 'I00F', 1, 'I00E', 0, 0, 0, 0, 0, 0, 'I00J', "", false)
            LinkItems(1, 'I02A', 1, 'I00H', 1, 'I021', 0, 0, 0, 0, 'I03N', "", false)
        endif
    endif
endfunction

function InitTrig_ItemPickedUp
    integer index = 0
    gg_trg_ItemPickedUp = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_ItemPickedUp, Player(index), EVENT_PLAYER_UNIT_PICKUP_ITEM, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddAction(gg_trg_ItemPickedUp, function Trig_ItemPickedUp_Actions)
endfunction
